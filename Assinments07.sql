use Hospital

--Q1
Select Id, Name, DOB, WardId
Into PatientIndexDemo
From Patients

Create Clustered Index IX_Patient_Id
On PatientIndexDemo(Id)

