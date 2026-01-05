create database healthcare;
use healthcare;


create table Diagnoses(
DiagnosisID int primary key,
DiagnosisName varchar(255)
);

create table Outcomes(
OutcomeID int primary key,
OutcomeName varchar(255)
);

create table Patients(
PatientID int primary key,
Name varchar(255),
Age int,
Gender char(1),
DiagnosisID int,
AdmissionDate date,
DischargeDate date,
OutcomeID int,
TreatmentCost decimal(10,2),
foreign key (DiagnosisID) references Diagnoses(DiagnosisID),
foreign key (OutcomeID) references Outcomes(OutcomeID)
);


create table Labs(
LabID int primary key,
PatientID int,
TestName varchar(255),
Result decimal(10,2),
NormalRange varchar(255),
foreign key (PatientID) references Patients(PatientID)
);

select * from Patients;
select * from Labs;
select * from Diagnoses;
select * from Outcomes;


-- retrieve patient detailed history 
select p.PatientID,p.Name,d.DiagnosisName,o.OutcomeName,l.TestName,l.Result,l.NormalRange
from Patients p 
join Diagnoses d on p.DiagnosisID = d.DiagnosisID
join Outcomes o on p.OutcomeID = o.OutcomeID
join Labs l on p.PatientID = l.PatientID
order by p.PatientID,l.TestName;

-- Average Lab results by diagnosis
select d.DiagnosisName,l.TestName,avg(l.Result) as AvgResult
from Patients p 
join Diagnoses d on p.DiagnosisID = d.DiagnosisID
join Labs l on p.PatientID = l.PatientID
group by d.DiagnosisName,l.TestName;

-- retrieve patients with abnormalities 
select p.PatientID,p.Name,count(*) as abnormalcount
from Patients p
join labs l on p.PatientID = l.PatientID
where (l.TestName = 'Blood Sugar' and l.result >120) or
(l.TestName = 'Cholestrol' and l.result >200) or
(l.TestName = 'Hemoglobin' and l.result >13)
group by p.PatientID , p.Name
order by abnormalcount desc;

-- Diagnosis with highest treatment cost 
select d.DiagnosisName,sum(p.TreatmentCost) as TotalCost
from Patients p
join Diagnoses d on p.DiagnosisID = d.DiagnosisID
group by d.diagnosisName
order by TotalCost desc;

-- patients at risk by age and gender 
select p.PatientID,p.Name,p.age,d.DiagnosisName,o.OutcomeName
from Patients p 
join Diagnoses d on p.DiagnosisID = d.DiagnosisID
join Outcomes o on p.OutcomeID = o.OutcomeID
where p.age>65 and gender ='M' and o.OutcomeName !='Recovered';

-- lab trends over time for specific patient 
select l.TestName,l.Result,p.AdmissionDate
from labs l
join Patients p on l.PatientID = p.PatientID
where p.PatientID in (2,4,6,8,10,12)
order by p.AdmissionDate;

-- distribution of outcomes by diagnosis
select d.DiagnosisName,o.OutcomeName,count(*) as outcomecount
from Patients p 
join Diagnoses d on p.DiagnosisID = d.DiagnosisID
join Outcomes o on p.OutcomeID = o.OutcomeID
group by d.DiagnosisName,o.OutcomeName
order by  d.DiagnosisName,o.OutcomeName desc;

