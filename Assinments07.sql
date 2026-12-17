use Hospital

--Q1
Select Id, Name, DOB, WardId
Into PatientIndexDemo
From Patients

Create Clustered Index IX_Patient_Id
On PatientIndexDemo(Id)

--Q2
Select Id 'ConsultantId' , Name 'ConsultantName', Salary
Into ConsultantIndexDemo
From Consultants

Create Clustered Index IX_Consultant_Id
On ConsultantIndexDemo(ConsultantId)

--Q03
Create NonClustered Index IX_Patients_WardId
On Patients(WardId)

--Q04
Create NonClustered Index IX_Consultants_Salary
On Consultants(Salary)

--Q05
Create NonClustered Index IX_PatientId_DrugCode
On DrugAdministrations(PatientId, DrugCode)

--Q06
Create NonClustered Index IX_Patients_WardId_Include_Name_DOB
On Patients(WardId)
Include (Name, DOB)

--Q07
Create Unique Index UQ_Consultants_Name
ON Consultants(Name)

--Q08
Create Table PatientDrugAssignmentDemo
(
    PatientId int ,
    DrugCode int,
    StartDate Date
)

Create Unique Index UQ_PatientId_DrugCode
on PatientDrugAssignmentDemo(PatientId, DrugCode)

--Q09
Insert Into PatientDrugAssignmentDemo(PatientId, DrugCode, StartDate)
Values (1, 1009 , '12-17-2026')

Insert Into PatientDrugAssignmentDemo(PatientId, DrugCode, StartDate)
Values (1, 1009 , '12-01-2026')
--Cannot insert duplicate key

--Q10
Exec sp_helpindex 'Patients'

--Q11
--select *
--From sys.tables

--select *
--From sys.indexes

Select t.name 'table name', i.name 'index name', i.type_desc 'index type'
From sys.tables t
Join sys.indexes i 
on t.object_id = i.object_id

--Q12
Drop Index IX_Consultants_Salary
on Consultants

--Q13
Create NonClustered Index IX_Patient_Searches
On Patients(WardId, DOB)

--Q14
Create NonClustered Index IX_DrugAdministrations_PatientId_DATE
On DrugAdministrations(PatientId, DATE)
Include (DrugCode, Dosage, Quantity)

