
CREATE TABLE patients (
patient_id int AUTO_INCREMENT,
first_name varchar(50),
last_name varchar(50),
gender enum('male','female','other'),
date_of_bith date,
phone_number varchar(15),
email varchar(100),
adress varchar(255)
);


CREATE TABLE rooms(
    room_id int(11) AUTO_INCREMENT,
    room_number varchar(10),
    room_type enum('General','Private','ICU'),
    availability tinyint(1)
);

CREATE TABLE admissions (
admission_id int  AUTO_INCREMENT,
patient_id int,
room_id int,
admission_date date,
discharge_date date
);


CREATE TABLE departments (
department_id int,
department_name varchar(50),
location varchar(100)
);




CREATE TABLE staff (
staff_id int(11) AUTO_INCREMENT,
first_name varchar(50),
last_name varchar(50),
jobtitle varchar(50),
phone_number varchar(15),
email varchar(100),
department_id int(11),
 PRIMARY KEY(staff_id),
FOREIGN key (department_id) REFERENCES departments(department_id)
);
    
CREATE TABLE doctors (
docter_id int AUTO_INCREMENT,
first_name varchar(50),
last_name varchar(50),
specialization varchar(50),
phone_number varchar(15),
email varchar(100),
department_id int,
    PRIMARY key(docter_id ),
 FOREIGN key (department_id) REFERENCES departments(department_id)
);




CREATE TABLE appointments (
appointment_id int AUTO_INCREMENT,
appointment_date date,
appointment_time time,
docter_id int,
patient_id int,
reason varchar(255),
     PRIMARY KEY(appointment_id),
      FOREIGN key (docter_id) REFERENCES doctors(docter_id),
FOREIGN key (patient_id) REFERENCES patients(patient_id)
);





CREATE TABLE prescriptions (
prescription_id int AUTO_INCREMENT,
patient_id int,
docter_id int,
medication_id int,
prescription_date date,
dosage_instructions varchar(255),
 PRIMARY KEY(prescription_id),
FOREIGN key (patient_id) REFERENCES patients(patient_id),
    FOREIGN key (docter_id) REFERENCES doctors(docter_id),
    FOREIGN key (medication_id) REFERENCES medications(medication_id)
);


CREATE TABLE medications(
	medication_id int PRIMARY KEY AUTO_INCREMENT,
    medication_name varchar(100),
    dosage varchar(50)
);

