--Department Insert
INSERT INTO department (name) VALUES ('HR');
INSERT INTO department (name) VALUES ('IT');

-- Designation Insert
INSERT INTO designation (name, parent_designation_id) VALUES ('CEO', NULL);
INSERT INTO designation (name, parent_designation_id) VALUES ('DEPT_HEAD', 1);
INSERT INTO designation (name, parent_designation_id) VALUES ('MANAGER', 2);
INSERT INTO designation (name, parent_designation_id) VALUES ('DEVELOPER', 3);
INSERT INTO designation (name, parent_designation_id) VALUES ('TESTER', 3);
INSERT INTO designation (name, parent_designation_id) VALUES ('INTERN', 3);


INSERT INTO employee (name, mobile_number, department_id, designation_id, report_to)
VALUES ('John CEO', '9990000001', NULL, 1, NULL);

-- Department Heads (reporting to CEO)
INSERT INTO employee (name, mobile_number, department_id, designation_id, report_to)
VALUES ('Alice HR Head', '9990000002', 1, 2, 1);
INSERT INTO employee (name, mobile_number, department_id, designation_id, report_to)
VALUES ('Bob IT Head', '9990000003', 2, 2, 1);

-- Managers (reporting to Dept Heads)
INSERT INTO employee (name, mobile_number, department_id, designation_id, report_to)
VALUES ('Carol HR Manager', '9990000004', 1, 3, 2);
INSERT INTO employee (name, mobile_number, department_id, designation_id, report_to)
VALUES ('David IT Manager', '9990000005', 2, 3, 3);

-- Developers (reporting to Managers)
INSERT INTO employee (name, mobile_number, department_id, designation_id, report_to)
VALUES ('Eve Developer', '9990000006', 2, 4, 5);

-- Developers (reporting to Managers)
INSERT INTO employee (name, mobile_number, department_id, designation_id, report_to)
VALUES ('Tim HR Developer', '9990000006', 1, 4, 4);

-- Developers (reporting to Managers)
INSERT INTO employee (name, mobile_number, department_id, designation_id, report_to)
VALUES ('Rim HR Developer', '9990000009', 1, 4, 4);
