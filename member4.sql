create database SocioSphere;
use SocioSphere;
create table Societies
(society_id varchar(20) primary key,society_name varchar(50) not null,
city varchar(30) not null default 'Rajpura',society_head varchar(50) not null,
total_residents int not null default 0 check (total_residents>=0),
created_at timestamp not null default current_timestamp);

create table Users
(user_id varchar(20) primary key,society_id varchar(20) not null,
foreign key (society_id) references Societies(society_id),name varchar(50) not null,
email varchar(50) not null unique,password_hash varchar(50),contact varchar(10) check (char_length(contact)=10),
age tinyint unsigned not null check (18<=age and age<=100),gender enum('Male','Female','Other'),
occupation varchar(30) not null,block_no varchar(30) not null,flat_no varchar(30) not null,
member_type enum('Citizen','Authority') not null default 'Citizen',
joined_at timestamp not null default current_timestamp);

create index users_role on Users(society_id,member_type);

INSERT INTO Societies (society_id, society_name, city, society_head, total_residents, created_at) VALUES
('GC-101', 'Gandhi Colony', 'Rajpura', 'Vansh Goyal', 14, '2022-08-14 11:42:19'),
('SN-202', 'Shayam Nagar', 'Rajpura', 'Ekjyot Kaur', 11, '2023-02-09 15:18:47'),
('DV-303', 'Dalima Vihar', 'Rajpura', 'Vikramaditya Rao', 12, '2023-06-23 10:05:33'),
('PP-404', 'Patel Park Enclave', 'Patiala', 'Harpreet Gill', 8, '2023-11-17 16:51:08'),
('RV-505', 'Rosewood Valley', 'Mohali', 'Siddharth Verma', 10, '2024-01-28 09:37:52'),
('GR-606', 'Greenfield Residency', 'Rajpura', 'Nandini Kulkarni', 7, '2024-05-04 14:12:26'),
('SL-707', 'Silver Oak Heights', 'Zirakpur', 'Manoj Tiwari', 9, '2024-07-19 12:29:44'),
('NP-808', 'New Panchsheel Colony', 'Patiala', 'Kavita Deshmukh', 6, '2024-10-03 17:04:15'),
('AV-909', 'Amrit Vihar', 'Chandigarh', 'Raghavendra Joshi', 10, '2025-01-12 10:49:38'),
('KS-1010', 'Kesar Springs', 'Rajpura', 'Simranjeet Kaur', 7, '2025-04-21 13:33:07');

INSERT INTO Users (user_id, society_id, name, email, password_hash, contact, age, gender, occupation, block_no, flat_no, member_type, joined_at) VALUES
('user-634086', 'GC-101', 'Vansh Goyal', 'goyalvansh63708@gmail.com', 'vansh12345', '9041208572', 20, 'Male', 'Software Engineer', 'Block A', 'Flat 707', 'Authority', '2022-08-15 10:14:22'),
('user-276128', 'GC-101', 'Ishaan Sen', 'i.sen70@gmail.com', 'ishaan_652!', '9814382309', 40, 'Male', 'Business Owner', 'Block B', 'Flat 402', 'Citizen', '2022-11-24 10:46:34'),
('user-697162', 'SN-202', 'Ekjyot Kaur', 'ekjyot@gmail.com', 'ekjyot123', '9876543210', 19, 'Female', 'Software Engineer', 'Block A', 'House 1', 'Authority', '2023-02-11 09:47:13'),
('user-179772', 'GC-101', 'Aditi Chaudhary', 'a.chaudhary28@gmail.com', 'aditi_845!', '9814290965', 27, 'Female', 'Chartered Accountant', 'Block A', 'Flat 702', 'Citizen', '2023-03-07 08:55:39'),
('user-384801', 'SN-202', 'Neha Saxena', 'n.saxena87@outlook.com', 'neha_624!', '9888297750', 77, 'Female', 'Dentist', 'Block B', 'Flat 302', 'Citizen', '2023-04-04 04:15:02'),
('user-701600', 'DV-303', 'Vikramaditya Rao', 'vikramaditya.rao@sociosphere.in', 'Vikramaditya#709', '9876119821', 38, 'Male', 'Assistant Professor', 'Block A', 'Flat 601', 'Authority', '2023-06-26 01:10:51'),
('user-252708', 'SN-202', 'Ishaan Gupta', 'ishaangupta84@gmail.com', 'Gupta95#', '7837625286', 73, 'Male', 'Software Engineer', 'Block B', 'Flat 401', 'Citizen', '2023-07-29 08:41:04'),
('user-344535', 'DV-303', 'Tushar Sharma', 't.sharma66@yahoo.co.in', 'Sharma31#', '7009488536', 23, 'Male', 'Architect', 'Block C', 'Flat 305', 'Citizen', '2023-09-19 13:48:58'),
('user-732189', 'GC-101', 'Harsh Dubey', 'harshdubey42@icloud.com', 'Harsh@2004', '9780102996', 39, 'Male', 'Retired Officer', 'Block C', 'Flat 804', 'Citizen', '2023-09-26 05:43:08'),
('user-238413', 'DV-303', 'Jaspreet Bansal', 'jaspreet_b1990@outlook.com', 'Jaspreet@1990', '9915799989', 39, 'Male', 'UX Designer', 'Block C', 'Flat 204', 'Citizen', '2023-10-06 16:39:48'),
('user-768132', 'SN-202', 'Arjun Arora', 'arjun_a1986@yahoo.co.in', 'Arjun@1994', '7837389639', 41, 'Male', 'Operations Lead', 'Block A', 'Flat 702', 'Citizen', '2023-11-11 12:11:11'),
('user-559313', 'PP-404', 'Harpreet Gill', 'harpreet.gill@sociosphere.in', 'Harpreet#259', '7837253359', 55, 'Male', 'Surgeon', 'Block A', 'House 42', 'Authority', '2023-11-18 11:51:11'),
('user-685204', 'GC-101', 'Aarav Saxena', 'aarav_s1985@gmail.com', 'Aarav@1984', '9888345612', 25, 'Male', 'Product Designer', 'Block A', 'Flat 705', 'Citizen', '2023-11-26 08:47:00'),
('user-202735', 'SN-202', 'Pallavi Chopra', 'p.chopra38@icloud.com', 'Chopra75#', '9417317481', 43, 'Female', 'Data Analyst', 'Block A', 'House 11', 'Citizen', '2023-12-06 20:26:47'),
('user-602884', 'GC-101', 'Vandana Arora', 'vandana.arora@icloud.com', 'Arora81#', '9815846294', 50, 'Female', 'UX Designer', 'Block C', 'Flat 105', 'Citizen', '2023-12-11 01:33:28'),
('user-842932', 'SN-202', 'Jaspreet Nambiar', 'j.nambiar12@icloud.com', 'Nambiar87#', '9417281125', 73, 'Male', 'Business Owner', 'Block B', 'House 22', 'Authority', '2024-01-09 22:28:07'),
('user-964040', 'RV-505', 'Siddharth Verma', 'siddharth.verma@sociosphere.in', 'Siddharth#700', '9814360825', 47, 'Male', 'Physician', 'Block A', 'Flat 104', 'Authority', '2024-01-30 20:31:37'),
('user-149277', 'DV-303', 'Ananya Tiwari', 'ananya_t1999@gmail.com', 'Tiwari90#', '9876180140', 23, 'Female', 'Pharmacist', 'Block A', 'Flat 203', 'Citizen', '2024-02-21 11:30:59'),
('user-118640', 'DV-303', 'Gurpreet Chawla', 'gurpreet.chawla.48@outlook.com', 'gurpreet_763!', '7009756207', 49, 'Male', 'Operations Lead', 'Block D', 'Flat 305', 'Citizen', '2024-04-08 11:11:41'),
('user-983641', 'SN-202', 'Navneet Sethi', 'navneet.sethi@gmail.com', 'Sethi80#', '9915913145', 38, 'Female', 'School Principal', 'Block D', 'Flat 104', 'Citizen', '2024-04-24 12:04:11'),
('user-811774', 'GR-606', 'Nandini Kulkarni', 'nandini.kulkarni@sociosphere.in', 'Nandini#761', '9780322872', 45, 'Female', 'Assistant Professor', 'Block A', 'Flat 601', 'Authority', '2024-05-07 15:56:38'),
('user-142670', 'SN-202', 'Priya Sharma', 'priya_s1977@gmail.com', 'Priya@1988', '9915617458', 78, 'Female', 'Financial Advisor', 'Block C', 'Flat 506', 'Citizen', '2024-05-23 09:08:35'),
('user-730855', 'GC-101', 'Esha Chopra', 'eshachopra22@gmail.com', 'Chopra15#', '7837436808', 19, 'Female', 'Architect', 'Block C', 'Flat 506', 'Citizen', '2024-06-20 21:08:45'),
('user-847028', 'SL-707', 'Manoj Tiwari', 'manoj.tiwari@sociosphere.in', 'Manoj#355', '8872592763', 47, 'Male', 'Tax Consultant', 'Tower 1', 'T1-506', 'Authority', '2024-07-21 17:00:45'),
('user-534812', 'GC-101', 'Aditya Sharma', 'aditya.sharma.63@gmail.com', 'Sharma61#', '9888968424', 27, 'Male', 'Assistant Professor', 'Block D', 'Flat 802', 'Authority', '2024-08-21 08:53:20'),
('user-753834', 'GR-606', 'Lavanya Sharma', 'l.sharma83@gmail.com', 'Sharma74#', '7009156664', 52, 'Female', 'Business Owner', 'Block C', 'Flat 606', 'Citizen', '2024-09-05 21:03:17'),
('user-701251', 'RV-505', 'Nikhil Chopra', 'nikhil_c1989@gmail.com', 'nikhil_784!', '9646123548', 21, 'Male', 'Dentist', 'Block B', 'Flat 602', 'Citizen', '2024-09-15 15:48:36'),
('user-460957', 'RV-505', 'Navneet Patel', 'navneet_p1976@gmail.com', 'Patel17#', '9888743364', 50, 'Female', 'Business Owner', 'Block B', 'Flat 801', 'Authority', '2024-09-30 02:54:30'),
('user-569339', 'NP-808', 'Kavita Deshmukh', 'kavita.deshmukh@sociosphere.in', 'Kavita#669', '7837777361', 42, 'Female', 'Surgeon', 'Block A', 'House 37', 'Authority', '2024-10-06 08:11:36'),
('user-409881', 'SL-707', 'Jasleen Arora', 'jasleen.arora.51@yahoo.co.in', 'jasleen_798!', '9780770306', 27, 'Female', 'Retired Officer', 'Tower 3', 'T3-606', 'Citizen', '2024-10-10 17:52:38'),
('user-130676', 'NP-808', 'Aditya Batra', 'aditya.batra@icloud.com', 'Batra13#', '8872134626', 39, 'Male', 'UX Designer', 'Block C', 'House 21', 'Citizen', '2024-10-31 09:35:13'),
('user-341263', 'SN-202', 'Swati Dubey', 'swati.dubey@icloud.com', 'swati_680!', '9814807356', 50, 'Female', 'IT Consultant', 'Block B', 'House 15', 'Citizen', '2024-11-11 15:58:34'),
('user-806466', 'PP-404', 'Divya Sheikh', 'divya.sheikh.23@gmail.com', 'Divya@1979', '7837141775', 48, 'Female', 'Chartered Accountant', 'Block B', 'House 1', 'Citizen', '2024-11-18 19:36:04'),
('user-753092', 'GC-101', 'Harish Iyer', 'harish.iyer.45@yahoo.co.in', 'Iyer71#', '7837672762', 51, 'Male', 'Bank Manager', 'Block C', 'Flat 204', 'Citizen', '2024-11-22 16:09:28'),
('user-223159', 'SL-707', 'Ritu Sood', 'ritu.sood.43@outlook.com', 'Ritu@1990', '9780565951', 30, 'Female', 'Architect', 'Tower 2', 'T2-301', 'Citizen', '2024-12-12 07:30:20'),
('user-321221', 'RV-505', 'Gurpreet Bedi', 'gurpreet.bedi@gmail.com', 'gurpreet_913!', '7009445517', 26, 'Male', 'Retired Officer', 'Block C', 'Flat 201', 'Citizen', '2024-12-28 12:57:13'),
('user-261087', 'RV-505', 'Esha Ahluwalia', 'esha_a1983@yahoo.co.in', 'esha_454!', '8872911195', 39, 'Female', 'Pharmacist', 'Block B', 'Flat 205', 'Citizen', '2024-12-30 01:34:27'),
('user-178453', 'SL-707', 'Tushar Aggarwal', 'tushar.aggarwal.11@icloud.com', 'tushar_271!', '7009989500', 33, 'Male', 'Tax Consultant', 'Tower 2', 'T2-602', 'Citizen', '2024-12-30 23:23:48'),
('user-465859', 'NP-808', 'Jaspreet Batra', 'jaspreet_b1998@outlook.com', 'Jaspreet@1994', '7009390344', 26, 'Male', 'Product Designer', 'Block D', 'House 24', 'Citizen', '2024-12-31 06:14:28'),
('user-963139', 'AV-909', 'Raghavendra Joshi', 'raghavendra.joshi@sociosphere.in', 'Raghavendra#228', '9814502706', 44, 'Male', 'Civil Engineer', 'Block A', 'Flat 805', 'Authority', '2025-01-13 01:20:23'),
('user-269480', 'GC-101', 'Jhanvi Bansal', 'jhanvibansal16@gmail.com', 'Jhanvi@1982', '8872318819', 62, 'Female', 'Interior Designer', 'Block B', 'Flat 105', 'Citizen', '2025-01-17 14:34:52'),
('user-530963', 'PP-404', 'Fatima Chaudhary', 'f.chaudhary45@icloud.com', 'Fatima@2002', '9780861527', 34, 'Female', 'Interior Designer', 'Block B', 'House 26', 'Citizen', '2025-01-17 20:55:05'),
('user-846848', 'GR-606', 'Vivaan Chawla', 'vivaan.chawla.77@outlook.com', 'Chawla62#', '7837972556', 51, 'Male', 'Surgeon', 'Block D', 'Flat 305', 'Citizen', '2025-01-19 13:14:44'),
('user-878495', 'SL-707', 'Akash Sen', 'akash_s1983@gmail.com', 'akash_465!', '9888369591', 46, 'Male', 'UX Designer', 'Tower 2', 'T2-202', 'Citizen', '2025-01-22 12:32:49'),
('user-461292', 'SL-707', 'Jhanvi Mishra', 'jhanvi.mishra@gmail.com', 'jhanvi_893!', '9815331367', 30, 'Female', 'School Principal', 'Tower 3', 'T3-502', 'Citizen', '2025-02-12 02:46:11'),
('user-177966', 'RV-505', 'Gauri Malhotra', 'gauri.malhotra.68@gmail.com', 'Malhotra27#', '9646522118', 40, 'Female', 'Operations Lead', 'Block D', 'Flat 103', 'Citizen', '2025-03-15 17:57:30'),
('user-890640', 'NP-808', 'Payal Patel', 'payal_p1998@outlook.com', 'payal_483!', '9876784923', 34, 'Female', 'Financial Advisor', 'Block B', 'House 5', 'Citizen', '2025-04-06 22:15:50'),
('user-760225', 'KS-1010', 'Simranjeet Kaur', 'simranjeet.kaur@sociosphere.in', 'Simranjeet#412', '9646121380', 49, 'Female', 'Architect', 'Block A', 'House 12', 'Authority', '2025-04-23 14:21:46'),
('user-658644', 'PP-404', 'Simran Kapoor', 's.kapoor49@gmail.com', 'Kapoor40#', '9915302427', 43, 'Female', 'Surgeon', 'Block A', 'House 21', 'Authority', '2025-05-24 22:31:50'),
('user-865115', 'GC-101', 'Simran Bhatia', 's.bhatia80@outlook.com', 'Bhatia46#', '9888812159', 27, 'Female', 'Bank Manager', 'Block D', 'Flat 404', 'Citizen', '2025-05-30 08:05:42'),
('user-154964', 'AV-909', 'Jaspreet Sheikh', 'j.sheikh78@gmail.com', 'Sheikh18#', '7837706092', 65, 'Male', 'UX Designer', 'Block B', 'Flat 603', 'Citizen', '2025-06-03 05:38:58'),
('user-806642', 'GR-606', 'Swati Kaur', 'swatikaur34@gmail.com', 'Swati@1991', '9876341078', 33, 'Female', 'Surgeon', 'Block D', 'Flat 702', 'Citizen', '2025-06-08 16:15:36'),
('user-314778', 'RV-505', 'Akash Joshi', 'a.joshi76@icloud.com', 'Akash@1978', '8146982499', 25, 'Male', 'Tax Consultant', 'Block C', 'Flat 704', 'Citizen', '2025-07-11 17:26:09'),
('user-634692', 'PP-404', 'Aditya Sood', 'a.sood42@yahoo.co.in', 'Sood57#', '9417727986', 39, 'Male', 'Product Designer', 'Block A', 'House 46', 'Citizen', '2025-07-25 03:37:29'),
('user-828793', 'AV-909', 'Roshni Sheikh', 'roshni.sheikh.50@yahoo.co.in', 'roshni_925!', '9646401847', 37, 'Female', 'Retired Officer', 'Block A', 'Flat 505', 'Citizen', '2025-08-02 12:14:03'),
('user-896719', 'KS-1010', 'Kritika Chawla', 'kritika_c1994@gmail.com', 'kritika_737!', '9876574442', 77, 'Female', 'IT Consultant', 'Block A', 'House 21', 'Citizen', '2025-09-19 18:52:04'),
('user-793570', 'KS-1010', 'Meera Chawla', 'meera_c2003@icloud.com', 'Meera@1988', '9815212411', 56, 'Female', 'Business Owner', 'Block A', 'Flat 305', 'Citizen', '2025-09-20 15:19:57'),
('user-100799', 'KS-1010', 'Ishaan Patel', 'ishaan_p1989@gmail.com', 'ishaan_573!', '9780801990', 73, 'Male', 'Software Engineer', 'Block B', 'Flat 406', 'Citizen', '2025-09-21 11:08:08'),
('user-178451', 'DV-303', 'Tushar Sandhu', 'tusharsandhu71@gmail.com', 'Sandhu80#', '9417393255', 44, 'Male', 'Surgeon', 'Block C', 'Flat 801', 'Citizen', '2025-09-22 21:02:30'),
('user-464753', 'AV-909', 'Vikram Verma', 'vikram_v1999@gmail.com', 'vikram_925!', '9876365532', 53, 'Other', 'Homemaker', 'Block C', 'Flat 501', 'Citizen', '2025-10-12 10:00:48'),
('user-556393', 'KS-1010', 'Vikram Mishra', 'vikram_m2002@icloud.com', 'Mishra49#', '9815557390', 22, 'Male', 'Homemaker', 'Block C', 'Flat 805', 'Citizen', '2025-10-14 00:00:41'),
('user-638610', 'AV-909', 'Tarun Chawla', 'tarunchawla37@outlook.com', 'tarun_286!', '9888558439', 51, 'Male', 'UX Designer', 'Block C', 'Flat 106', 'Citizen', '2025-10-19 20:31:15'),
('user-865570', 'GC-101', 'Sumit Gill', 'sumit.gill@yahoo.co.in', 'Gill29#', '9417611832', 21, 'Male', 'Assistant Professor', 'Block C', 'Flat 706', 'Citizen', '2025-11-03 19:27:14'),
('user-281191', 'RV-505', 'Simran Sood', 'simran.sood.16@yahoo.co.in', 'Sood37#', '9814222284', 36, 'Female', 'Business Owner', 'Block C', 'Flat 106', 'Citizen', '2025-11-26 02:52:52'),
('user-288889', 'DV-303', 'Muskan Sethi', 'muskansethi66@yahoo.co.in', 'Muskan@1987', '9780645959', 47, 'Female', 'School Principal', 'Block B', 'Flat 401', 'Authority', '2025-12-14 19:18:32'),
('user-331198', 'PP-404', 'Muskan Saxena', 'muskan.saxena.49@outlook.com', 'Muskan@1989', '9888350935', 27, 'Female', 'Journalist', 'Block C', 'House 16', 'Citizen', '2025-12-26 18:08:11'),
('user-353473', 'KS-1010', 'Divya Patel', 'divya_p1980@gmail.com', 'divya_110!', '9815531960', 46, 'Female', 'Surgeon', 'Block B', 'Flat 502', 'Citizen', '2026-01-01 04:23:37'),
('user-192385', 'SL-707', 'Jaspreet Iyer', 'jaspreet.iyer.62@gmail.com', 'Jaspreet@1988', '7837842183', 25, 'Male', 'School Principal', 'Tower 3', 'T3-101', 'Citizen', '2026-01-22 03:28:56'),
('user-959707', 'NP-808', 'Mohit Khanna', 'm.khanna32@gmail.com', 'Khanna37#', '9915526283', 39, 'Other', 'Homemaker', 'Block A', 'House 48', 'Citizen', '2026-01-22 12:08:30'),
('user-348875', 'PP-404', 'Kritika Saxena', 'kritika.saxena.79@gmail.com', 'Kritika@2004', '7009805806', 25, 'Female', 'Chartered Accountant', 'Block D', 'House 15', 'Citizen', '2026-01-25 09:39:06'),
('user-993016', 'AV-909', 'Gaurav Kaur', 'gaurav_k1978@gmail.com', 'Kaur69#', '9417676167', 58, 'Male', 'Pharmacist', 'Block A', 'Flat 503', 'Authority', '2026-02-10 23:03:04'),
('user-749533', 'DV-303', 'Swati Mehta', 'swati.mehta@gmail.com', 'Swati@1993', '7009514569', 46, 'Female', 'Surgeon', 'Block D', 'Flat 204', 'Citizen', '2026-02-24 09:34:53'),
('user-856181', 'GR-606', 'Kartik Nair', 'kartiknair89@icloud.com', 'Kartik@1999', '9417688790', 19, 'Male', 'Data Analyst', 'Block C', 'Flat 104', 'Citizen', '2026-04-07 02:53:20'),
('user-662970', 'NP-808', 'Simran Sandhu', 's.sandhu92@gmail.com', 'Sandhu70#', '9646426878', 37, 'Female', 'Tax Consultant', 'Block B', 'House 13', 'Citizen', '2026-04-13 04:20:45'),
('user-535118', 'GR-606', 'Komal Sood', 'komal.sood.71@outlook.com', 'Sood47#', '9876596609', 33, 'Female', 'Chartered Accountant', 'Block A', 'Flat 603', 'Citizen', '2026-04-20 03:57:19'),
('user-252246', 'RV-505', 'Shreya Batra', 'shreya.batra.25@outlook.com', 'shreya_935!', '8872855867', 60, 'Female', 'Homemaker', 'Block B', 'Flat 201', 'Citizen', '2026-05-11 18:24:10'),
('user-766562', 'DV-303', 'Ritesh Tiwari', 'r.tiwari38@gmail.com', 'Tiwari36#', '8146552758', 31, 'Male', 'Architect', 'Block A', 'Flat 504', 'Citizen', '2026-05-27 13:13:34'),
('user-386269', 'RV-505', 'Zoya Kapoor', 'zoyakapoor16@icloud.com', 'zoya_217!', '9417442945', 29, 'Female', 'Surgeon', 'Block C', 'Flat 503', 'Citizen', '2026-06-02 18:54:08'),
('user-365744', 'GC-101', 'Varun Ahluwalia', 'v.ahluwalia39@icloud.com', 'varun_462!', '9814349645', 25, 'Other', 'Financial Advisor', 'Block B', 'Flat 201', 'Authority', '2026-06-10 20:15:55'),
('user-747434', 'AV-909', 'Pranav Nambiar', 'p.nambiar59@gmail.com', 'Nambiar88#', '9815229151', 47, 'Male', 'Assistant Professor', 'Block C', 'Flat 503', 'Citizen', '2026-06-11 17:37:30'),
('user-106514', 'PP-404', 'Muskan Rana', 'muskan_r1996@gmail.com', 'Muskan@1979', '9915682172', 52, 'Female', 'Civil Engineer', 'Block A', 'House 37', 'Citizen', '2026-06-18 13:48:27'),
('user-824773', 'GR-606', 'Muskan Bhatia', 'muskan.bhatia.89@gmail.com', 'muskan_300!', '9815451804', 36, 'Female', 'Bank Manager', 'Block D', 'Flat 206', 'Citizen', '2026-06-22 08:14:37'),
('user-724237', 'DV-303', 'Divya Dubey', 'divya.dubey@outlook.com', 'divya_129!', '7009632419', 63, 'Female', 'Homemaker', 'Block B', 'Flat 202', 'Citizen', '2026-06-23 16:51:47'),
('user-774016', 'SL-707', 'Lavanya Kaur', 'lavanya.kaur@icloud.com', 'Kaur86#', '9417176710', 63, 'Female', 'Financial Advisor', 'Tower 3', 'T3-603', 'Citizen', '2026-07-08 06:45:28'),
('user-385655', 'SN-202', 'Roshni Sharma', 'roshnisharma15@icloud.com', 'Roshni@1995', '8146775718', 52, 'Female', 'Interior Designer', 'Block C', 'Flat 304', 'Citizen', '2026-07-29 13:57:28'),
('user-569396', 'SL-707', 'Varun Saxena', 'varun.saxena.28@gmail.com', 'Varun@1989', '9915832185', 38, 'Male', 'Data Analyst', 'Tower 3', 'T3-104', 'Authority', '2026-08-01 08:17:48'),
('user-879444', 'DV-303', 'Vandana Chaudhary', 'vandana.chaudhary.35@yahoo.co.in', 'vandana_226!', '8872170294', 33, 'Female', 'Marketing Manager', 'Block B', 'Flat 206', 'Citizen', '2026-08-22 18:54:37'),
('user-228318', 'DV-303', 'Dev Kaur', 'dev.kaur.16@outlook.com', 'Kaur94#', '9646179894', 68, 'Male', 'Data Analyst', 'Block A', 'Flat 202', 'Citizen', '2026-09-02 23:37:09'),
('user-220838', 'KS-1010', 'Karan Gupta', 'karan_g1998@yahoo.co.in', 'Gupta14#', '9646748082', 69, 'Male', 'Financial Advisor', 'Block B', 'Flat 301', 'Citizen', '2026-09-09 07:32:53'),
('user-277549', 'SN-202', 'Pallavi Gill', 'pallavi_g1987@gmail.com', 'pallavi_134!', '7837610650', 26, 'Female', 'Physician', 'Block B', 'Flat 805', 'Citizen', '2026-09-12 15:23:26'),
('user-702305', 'AV-909', 'Esha Nair', 'esha.nair@gmail.com', 'Nair25#', '9814537582', 60, 'Female', 'Journalist', 'Block D', 'Flat 802', 'Citizen', '2026-10-22 14:50:27'),
('user-538665', 'AV-909', 'Mayank Kaur', 'mayank.kaur@yahoo.co.in', 'Kaur81#', '9876514713', 25, 'Male', 'Assistant Professor', 'Block D', 'Flat 505', 'Citizen', '2026-10-28 03:27:25'),
('user-148152', 'GC-101', 'Dev Chawla', 'd.chawla39@yahoo.co.in', 'Chawla59#', '7009278069', 30, 'Male', 'UX Designer', 'Block A', 'Flat 501', 'Citizen', '2026-10-31 14:12:56'),
('user-827218', 'AV-909', 'Harsh Malhotra', 'harsh_m1994@icloud.com', 'Malhotra83#', '9646931630', 25, 'Male', 'Advocate', 'Block C', 'Flat 801', 'Citizen', '2026-11-13 10:50:43');


DELIMITER #

CREATE TRIGGER residentadd
AFTER INSERT ON Users
FOR EACH ROW
BEGIN
    UPDATE Societies 
    SET total_residents = total_residents + 1 
    WHERE society_id = NEW.society_id;
END#

CREATE TRIGGER residentremove
AFTER DELETE ON Users
FOR EACH ROW
BEGIN
    UPDATE Societies 
    SET total_residents = GREATEST(total_residents - 1, 0)
    WHERE society_id = OLD.society_id;
END#

CREATE PROCEDURE sp_Users(IN p_society_id VARCHAR(20))
BEGIN
    IF p_society_id IS NULL OR NOT EXISTS (SELECT 1 FROM Societies WHERE society_id = p_society_id) THEN
        SELECT 'Society with this id does not exist.' AS message;
    ELSE
        SELECT user_id, name, email, contact, block_no, flat_no, member_type 
        FROM Users 
        WHERE society_id = p_society_id;
    END IF;
END#

CREATE PROCEDURE sp_head_transfer(
    IN old_head_id VARCHAR(20),
    IN new_head_id VARCHAR(20),
    IN p_society_id VARCHAR(20)
)
BEGIN
    DECLARE new_head_name VARCHAR(50);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'ERROR: Head transfer failed. Transaction rolled back.' AS message;
    END;

    -- 1. Prevent transferring headship to the exact same user
    IF old_head_id = new_head_id THEN
        SELECT 'Old head and new head cannot be the same user.' AS message;

    -- 2. Verify new head belongs to the society AND old head is the actual current society_head
    ELSEIF NOT EXISTS (
        SELECT 1 FROM Users 
        WHERE user_id = new_head_id AND society_id = p_society_id
    ) OR NOT EXISTS (
        SELECT 1 
        FROM Users u
        INNER JOIN Societies s ON u.society_id = s.society_id
        WHERE u.user_id = old_head_id 
          AND u.society_id = p_society_id
          AND u.member_type = 'Authority'
          AND u.name = s.society_head
    ) THEN
        SELECT 'Input parameters incorrect or old_head_id is not the current society head.' AS message;

    ELSE
        SELECT name INTO new_head_name 
        FROM Users 
        WHERE user_id = new_head_id AND society_id = p_society_id;

        START TRANSACTION;
            UPDATE Users SET member_type = 'Authority' WHERE user_id = new_head_id;
            UPDATE Users SET member_type = 'Citizen' WHERE user_id = old_head_id;
            UPDATE Societies SET society_head = new_head_name WHERE society_id = p_society_id;
        COMMIT;

        SELECT CONCAT('SUCCESS: Head transferred to ', new_head_name, ' for ', p_society_id) AS message;
    END IF;
END#

DELIMITER ;

CREATE VIEW v_Societies AS 
SELECT society_id, society_name, city, society_head, total_residents
FROM Societies;

CREATE VIEW v_authority_count AS 
SELECT 
    s.society_name AS Society,
    COUNT(u.user_id) AS Authority_Members 
FROM Societies s
LEFT JOIN Users u 
    ON u.society_id = s.society_id 
    AND u.member_type = 'Authority'
GROUP BY s.society_id, s.society_name 
ORDER BY s.society_name ASC;