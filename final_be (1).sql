-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 22, 2024 at 04:55 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `final_be`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_about_details`
--

CREATE TABLE `tbl_about_details` (
  `detail_id` int(11) NOT NULL,
  `about_id` int(11) NOT NULL,
  `details` varchar(500) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_about_details`
--

INSERT INTO `tbl_about_details` (`detail_id`, `about_id`, `details`, `flag`) VALUES
(3, 2, 'To inculcate entrepreneurial skills of students.', 1),
(4, 2, 'To cultivate human values in students.', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_about_information`
--

CREATE TABLE `tbl_about_information` (
  `id` int(11) NOT NULL,
  `main_point` varchar(500) NOT NULL,
  `details` text NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_about_information`
--

INSERT INTO `tbl_about_information` (`id`, `main_point`, `details`, `flag`) VALUES
(1, 'Prinicipal\'s Message', 'SKN Sinhgad Institute of Technology & Science was established in 2011, under the brand name of ‘Sinhgad Institutes’. It is located in Lonavala - a place of tourist attraction. The campus is fully residential having all amenities like Hostels, Open air theater, Medical hospital, Canteens, Messes, Sports grounds etc.\n\nThe special advantage of being a residential-college is that apart from teaching the Savitribai Phule Pune University curriculum, we are able to take extra effort & time to groom the students’ personality. Evening hours after regular lectures are used productively to impart courses like - Soft skill training, Value addition programs (VAP), Project based learning (PBL), CAT/GRE Training centre, Sports & Cultural activities and many more.\n\nThe Institute provides a favorable atmosphere for imbibing knowledge and generating new ideas. I expect my students to explore and demonstrate their innate potential so as to make learning a vibrant and enjoyable experience in the four years they are with us.\n\n', 1),
(2, 'Vision And Mission', 'VISION :\r\nWe are committed to produce not only good engineers but good human beings, also.      \r\n\r\n\r\n\r\nMISSION :\r\nHolistic development of students and teachers is what we believe in and work for. We strive to achieve this by imbibing a unique value system, transparent work culture, excellent academic and physical environment conducive to learning, creativity & technology transfer. Our mandate is to generate, preserve and share knowledge for developing a vibrant Society.\r\n \r\n ', 1),
(3, 'Why us', 'At “GlobTech Solutions\" we assure our clients delightness with below key offerings \n1. Trust & Honesty  \n2. Timely offering services\n3. Versatile technically experience  \n4. Confidentiality of data\n5. Updated to latest technology   \n6. Client Satisfaction with competitive cost.\n', 0),
(4, 'Our Team', 'Actively seek out new sales opportunities through cold calling, networking and social media.Set up meetings with potential clients and listen to their wishes and concerns.Prepare and deliver appropriate presentations on products and services.Create frequent reviews and reports with sales and financial data.others relevant activities as required.', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_academic_year`
--

CREATE TABLE `tbl_academic_year` (
  `academic_id` int(11) NOT NULL,
  `startyear` varchar(10) NOT NULL,
  `endyear` varchar(10) NOT NULL,
  `flag` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_academic_year`
--

INSERT INTO `tbl_academic_year` (`academic_id`, `startyear`, `endyear`, `flag`) VALUES
(1, '2022', '2023', 0),
(2, '2021', '2022', 0),
(3, '2022', '2023', 0),
(4, '2018', '2019', 0),
(5, '2017', '2018', 0),
(6, '2016', '2017', 0),
(7, '2022', '2023', 1),
(8, '2021', '2022', 1),
(9, '2020', '2021', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `aid` int(11) NOT NULL,
  `username` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_admin`
--

INSERT INTO `tbl_admin` (`aid`, `username`, `password`) VALUES
(1, 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_assign_project_to_teacher`
--

CREATE TABLE `tbl_assign_project_to_teacher` (
  `assign_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `status` int(11) DEFAULT NULL,
  `reason` varchar(500) DEFAULT NULL,
  `flag` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_assign_project_to_teacher`
--

INSERT INTO `tbl_assign_project_to_teacher` (`assign_id`, `teacher_id`, `project_id`, `status`, `reason`, `flag`) VALUES
(1, 1, 9, NULL, NULL, 0),
(2, 5, 10, NULL, NULL, 0),
(3, 2, 13, NULL, NULL, 0),
(4, 2, 14, NULL, NULL, 0),
(5, 2, 9, NULL, NULL, 0),
(6, 1, 16, NULL, NULL, 0),
(7, 3, 16, NULL, NULL, 0),
(8, 3, 16, NULL, NULL, 1),
(9, 1, 17, NULL, NULL, 1),
(10, 1, 16, NULL, NULL, 1),
(11, 2, 18, NULL, NULL, 1),
(12, 1, 1, NULL, NULL, 1),
(13, 1, 2, NULL, NULL, 1),
(14, 1, 3, NULL, NULL, 1),
(15, 5, 4, NULL, NULL, 1),
(16, 5, 4, NULL, NULL, 1),
(17, 2, 0, NULL, NULL, 1),
(18, 3, 6, NULL, NULL, 1),
(19, 3, 7, NULL, NULL, 1),
(20, 1, 8, NULL, NULL, 1),
(21, 1, 2, NULL, NULL, 1),
(22, 1, 3, NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_assign_technology_teacher`
--

CREATE TABLE `tbl_assign_technology_teacher` (
  `assign_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `tech_id` int(11) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_assign_technology_teacher`
--

INSERT INTO `tbl_assign_technology_teacher` (`assign_id`, `teacher_id`, `course_id`, `tech_id`, `flag`) VALUES
(1, 1, 2, 1, 0),
(2, 2, 1, 2, 0),
(3, 3, 1, 5, 0),
(4, 5, 1, 6, 0),
(5, 1, 1, 2, 1),
(6, 2, 1, 5, 1),
(7, 3, 1, 6, 1),
(8, 4, 1, 12, 1),
(9, 5, 4, 10, 1),
(10, 6, 4, 11, 1),
(11, 7, 2, 7, 1),
(12, 8, 4, 10, 1),
(13, 9, 2, 3, 1),
(14, 10, 3, 4, 1),
(15, 11, 3, 4, 1),
(16, 2, 4, 14, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_client_portfolio`
--

CREATE TABLE `tbl_client_portfolio` (
  `client_id` int(11) NOT NULL,
  `data` text NOT NULL,
  `path` varchar(300) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_client_portfolio`
--

INSERT INTO `tbl_client_portfolio` (`client_id`, `data`, `path`, `flag`) VALUES
(1, 'Click the buttons below to show and hide another element via class changes. You can use a link with the href attribute, or a button with the data-target attribute. In both cases, the data-toggle=\"collapse\" is required.', 'Tulips.jpg', 1),
(2, 'Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. ', 'Penguins.jpg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_contact`
--

CREATE TABLE `tbl_contact` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `contact` varchar(20) NOT NULL,
  `email` varchar(300) NOT NULL,
  `service` varchar(500) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_contact`
--

INSERT INTO `tbl_contact` (`id`, `name`, `contact`, `email`, `service`, `description`) VALUES
(1, 'Gitanjali', '', 'bhapkargitanjali11@gmail.com', '5', ''),
(2, 'Sandip', '9960685025', 'sandipnagode@gmail.com', '4', 'Test Page '),
(3, 'Ramkrushna Bhapkar', '8380029541', 'ramkrushnabhapkar@gmail.com', 'JIGS & FIXTURE DESIGN', 'Want to know more details about this service'),
(4, 'ABCD', '8965234017', 'bhapkargitanjali@gmail.com', 'REVERSE ENGINEERING  ,VALUE ENGINEERING  ,PRODUCT DESIGN  ,3D MODELLING  ', 'please type here description'),
(5, 'Ramkrushna', '8888080407', 'ramkrushnabhapkar@gmail.com', '3D MODELLING  ,CAD CONVERSION / MIGRATION  ,JIGS &amp; FIXTURE DESIGN  ,2D DRAFTING SERVICES', 'Add Service Description Here'),
(6, 'Ramkrushna Bhapkar', '8380029541', 'bhapkarramkrushna @gmail.com', 'CAD CONVERSION / MIGRATION  ,JIGS &amp; FIXTURE DESIGN  ,2D DRAFTING SERVICES  ,PRODUCT DESIGN  ,REVERSE ENGINEERING', 'Hello Admin we want to send you service documentation request'),
(7, 'Anjali ', '9960685025', 'bhapkargitanjali11@gmail.com', 'JIGS &amp; FIXTURE DESIGN  ,2D DRAFTING SERVICES', 'Service Details'),
(8, 'Gitanjali', '9960685025', 'bhapkargitanjali11@gmail.com', '3D MODELLING  ,JIGS &amp; FIXTURE DESIGN  ,VALUE ENGINEERING', 'Enter Service Description Here'),
(9, 'Sandip', '8888080407', 'nagode.sandip11@gmail.com', 'PRODUCT DESIGN  ,VALUE ENGINEERING  ,PRODUCT DESIGN  ,2D DRAFTING SERVICES', 'OK');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_course`
--

CREATE TABLE `tbl_course` (
  `course_id` int(11) NOT NULL,
  `course` varchar(200) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_course`
--

INSERT INTO `tbl_course` (`course_id`, `course`, `flag`) VALUES
(1, 'Computer Engineering', 1),
(2, 'Mechanical Engineering', 1),
(3, 'Civil Engineering', 1),
(4, 'Information Technology', 1),
(5, 'Instrumentation Engineering', 1),
(6, 'Electronics and Telecommunications', 1),
(7, 'Electronic Engineering', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_home_information`
--

CREATE TABLE `tbl_home_information` (
  `id` int(11) NOT NULL,
  `information` varchar(500) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_home_information`
--

INSERT INTO `tbl_home_information` (`id`, `information`, `flag`) VALUES
(1, 'We appreciate your interest in GlobTech Solutions and hope to share a little about our company.', 1),
(2, 'We’ve built our business and reputation on trust, loyalty, quality & demonstrated performance.', 1),
(3, 'Client satisfaction is our aim, and we work to achieve the same.', 1),
(4, 'Our exposure and technical competency in various domains makes us capable and responsive to client’s requirement.', 1),
(5, 'At GlobTech Solutions, we believe in delighting our clients by providing services at optimum cost, with best quality on right time.', 1),
(6, 'We are always happy to serve for end to end solutions, kindly do revert for your requirements.', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_project_group`
--

CREATE TABLE `tbl_project_group` (
  `group_id` int(11) NOT NULL,
  `registration_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_project_group`
--

INSERT INTO `tbl_project_group` (`group_id`, `registration_id`, `student_id`, `flag`) VALUES
(1, 5, 8, 1),
(2, 5, 5, 1),
(3, 5, 2, 1),
(4, 0, 6, 1),
(5, 0, 8, 1),
(6, 6, 2, 1),
(7, 6, 1, 1),
(8, 6, 3, 1),
(9, 7, 4, 1),
(10, 7, 1, 1),
(11, 8, 3, 1),
(12, 8, 6, 1),
(13, 8, 8, 1),
(14, 8, 1, 1),
(15, 8, 4, 1),
(16, 9, 4, 1),
(17, 9, 1, 1),
(18, 9, 8, 1),
(19, 10, 3, 1),
(20, 10, 6, 1),
(21, 12, 8, 1),
(22, 12, 4, 1),
(23, 13, 4, 1),
(24, 13, 8, 1),
(25, 14, 1, 1),
(26, 14, 4, 1),
(27, 14, 3, 1),
(28, 15, 6, 1),
(29, 15, 8, 1),
(30, 15, 7, 1),
(31, 16, 6, 1),
(32, 16, 8, 1),
(33, 16, 7, 1),
(34, 17, 6, 1),
(35, 17, 7, 1),
(36, 17, 8, 1),
(37, 16, 8, 1),
(38, 16, 6, 1),
(39, 16, 7, 1),
(40, 17, 6, 1),
(41, 17, 7, 1),
(42, 18, 6, 1),
(43, 18, 7, 1),
(44, 1, 6, 1),
(45, 1, 7, 1),
(46, 2, 9, 1),
(47, 2, 11, 1),
(48, 2, 10, 1),
(49, 0, 9, 1),
(50, 0, 7, 1),
(51, 3, 7, 1),
(52, 4, 7, 1),
(53, 4, 9, 1),
(54, 4, 8, 1),
(55, 5, 8, 1),
(56, 5, 7, 1),
(57, 5, 9, 1),
(58, 6, 8, 1),
(59, 6, 7, 1),
(60, 6, 6, 1),
(61, 6, 9, 1),
(62, 7, 7, 1),
(63, 7, 8, 1),
(64, 8, 6, 1),
(65, 8, 8, 1),
(66, 8, 7, 1),
(67, 9, 6, 1),
(68, 9, 8, 1),
(69, 9, 7, 1),
(70, 2, 6, 1),
(71, 2, 7, 1),
(72, 3, 7, 1),
(73, 3, 6, 1),
(74, 3, 8, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_project_registration`
--

CREATE TABLE `tbl_project_registration` (
  `registration_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `tech_id` int(11) NOT NULL,
  `project_title` varchar(200) NOT NULL,
  `company_name` varchar(200) DEFAULT NULL,
  `sponsership_letter` varchar(200) DEFAULT NULL,
  `synopsis` varchar(200) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `rejection_reason` varchar(300) DEFAULT NULL,
  `remark` text NOT NULL,
  `status` int(11) DEFAULT NULL,
  `submit_status` tinyint(1) DEFAULT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_project_registration`
--

INSERT INTO `tbl_project_registration` (`registration_id`, `student_id`, `tech_id`, `project_title`, `company_name`, `sponsership_letter`, `synopsis`, `date`, `rejection_reason`, `remark`, `status`, `submit_status`, `flag`) VALUES
(1, 6, 2, 'online project submission ', '', '', 'b. e. project diary .pdf', '2024-03-21', NULL, 'improve the chnages that are re', 1, 1, 1),
(2, 6, 2, 'travel buddy', '', '', 'Introankit.docx', '2024-05-31', NULL, '', 0, NULL, 1),
(3, 6, 2, 'smart iot syatem', '', '', 'Introankit.docx', '2024-05-31', NULL, '', 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_project_submit`
--

CREATE TABLE `tbl_project_submit` (
  `submission_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `tech_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `company_letter` varchar(200) NOT NULL,
  `project_documentation` varchar(200) NOT NULL,
  `project_ppt` varchar(200) NOT NULL,
  `project_zip` varchar(200) NOT NULL,
  `submission_date` date NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_project_submit`
--

INSERT INTO `tbl_project_submit` (`submission_id`, `project_id`, `tech_id`, `student_id`, `company_letter`, `project_documentation`, `project_ppt`, `project_zip`, `submission_date`, `flag`) VALUES
(1, 1, 2, 6, '', 'Introankit.docx', 'B.E Project Synopsis Format.pptx', 'fibonacci.zip', '2024-03-21', 1),
(2, 2, 5, 6, '', 'CSDF notes.docx', 'B.E Project Synopsis Format (1).pptx', 'fibonacci (1).zip', '2024-03-21', 1),
(3, 4, 5, 7, '', 'Unit Test_1_Deep Learning.pdf', 'pptexamples.ppt', 'sample-zip-file.zip', '2024-03-22', 1),
(4, 5, 5, 8, '', 'DL Mini Project.docx', 'pptexamples (1).ppt', 'sample-zip-file (1).zip', '2024-03-22', 1),
(5, 7, 6, 7, '', 'AnkitShingote_Rusme1.pdf', 'pptexamples.ppt', 'sample-zip-file.zip', '2024-03-22', 1),
(6, 8, 2, 6, '', 'cert.docx', 'B.E Project Synopsis Format.pptx', 'sample-zip-file.zip', '2024-04-16', 1),
(7, 3, 2, 6, '', 'cert.docx', 'B.E Project Synopsis Format.pptx', 'sample-zip-file.zip', '2024-05-31', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_services`
--

CREATE TABLE `tbl_services` (
  `service_id` int(11) NOT NULL,
  `name` varchar(300) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(500) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_services`
--

INSERT INTO `tbl_services` (`service_id`, `name`, `description`, `image`, `flag`) VALUES
(1, 'Other', '', '', 2),
(2, 'Computer Engineering', 'The Computer Engineering Department is provide four years BE program which start from 2011 in the institute. It Strives to offer student excellent instruction and Educational opportunities in information technology world. It endeavors to provide its student a durable technical foundation in an environment of rapid technical change, to enable and promote their professional growth through contact with best profession practice, and to play a role of resource and technical leadership in the regional communities.', 'CompterEng.jpg', 1),
(3, 'Electrical Engineering', 'The Department was established in 2011 with an intake of 60 students.\nKey strengths of department are well qualified teaching & non-teaching experienced staff,  Established labs, good placement record.\nAim of our department is to provide all technical and Co-curricular guidance for the upliftment of the students.', 'Eletrical.jpg', 1),
(4, 'Information Technology', 'The Information Technology Department is provide four years BE program which start from 2011 in the institute. It Strives to offer student excellent instruction and Educational opportunities in information technology world. It endeavors to provide its student a durable technical foundation in an environment of rapid technical change, to enable and promote their professional growth through contact with best profession practice, and to play a role of resource and technical leadership in the regional communities.', 'computer.jpg', 1),
(5, 'Instrumentation Engineering', 'The competition due to globalization has resulted in better process control, optimum utilization of resources & higher level of automation in all industry sectors.  The demand for automation is increasing day by day.  To face these challeges, competent Instrumentation and control engineers are required.  Instrumentation and control engineering involves the applictions of instruments for measurement and control.  Design of instruments and their applictions are two inherent aspects in Instrumentation.  Further, installation, commissioning and maintenance of Instrumentation systems are interal part of Instrumenttion and control engineering.  Instrumentation Engineers are the lead persons for Automation and Control.  ', 'InstrumentationEngineering.jpg', 1),
(6, 'Electronics and Telecommunications', ' The institute is approved by All India council for Technical Education (AICTE) and is affiliated to SPPU. ', 'electronicsandcomunicationengineering.jpg', 1),
(7, 'Mechanical Engineering', 'The Mechanical Engineering Department is established in 2011 with intake 60 students. Present intake capacity is 120. The Mechanical Engineering Department has well qualified and experienced faculties. Department is equipped with state-of- the art laboratories with modern instruments, contemporary equipment’s, advanced software and various amenities.', 'MechanicalEngineering.jpg', 1),
(8, 'Civil Engineering', 'Education is fundamental for the complete development of individuals is a truth. The Department of Civil Engineering. Established in 2011 has a distinction of being the oldest department in this institute. The department has kept updating to well equip laboratories. The department offers consultancy in various field of Civil Engineering. Faculty of the department is highly qualified experienced and fully dedicated for academic and other co-curricular activities.    Presently department contributing various activities like paper presentation ,blood donation and tree plantation .The students are provided placement with the help of training and placement cell of the Institute.', 'Civil_Engineering.jpg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_service_details`
--

CREATE TABLE `tbl_service_details` (
  `detail_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `details` varchar(500) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_service_details`
--

INSERT INTO `tbl_service_details` (`detail_id`, `service_id`, `details`, `flag`) VALUES
(1, 1, 'Forging Components', 1),
(2, 1, 'Casting Components', 1),
(3, 1, 'Sheet Metal Parts.', 1),
(4, 1, '3D Scanning', 1),
(5, 1, 'Fabricated Components.', 1),
(6, 1, 'Injection-Molded Parts', 1),
(7, 1, 'CMM Inspection.', 1),
(8, 1, 'Benchmarking', 1),
(9, 1, 'Detailed Part Specifications', 1),
(10, 1, 'Drawing &amp; Modeling Packages', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_slider`
--

CREATE TABLE `tbl_slider` (
  `slider_id` int(11) NOT NULL,
  `slogan` varchar(500) NOT NULL,
  `image` varchar(300) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_slider`
--

INSERT INTO `tbl_slider` (`slider_id`, `slogan`, `image`, `flag`) VALUES
(1, 'Well Organized for Well Satisfied', '5.png', 1),
(2, 'Loyal Service is our magic Formula', '4.png', 1),
(3, 'You are in good hands', '3.png', 1),
(4, 'We sail on the ship of trust', '4.png', 1),
(5, ' a ', '5.png', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_student`
--

CREATE TABLE `tbl_student` (
  `student_id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact` varchar(20) NOT NULL,
  `address` varchar(300) NOT NULL,
  `password` varchar(50) NOT NULL,
  `course_id` int(11) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_student`
--

INSERT INTO `tbl_student` (`student_id`, `name`, `email`, `contact`, `address`, `password`, `course_id`, `flag`) VALUES
(1, 'Shivam Koli', 'shivamkoli@gmail.com', '9858749858', '', '1111', 4, 1),
(2, 'JOSHI KAUSTUBH ', 'joshikaustubh@gmail.com', '8989587478', '', '1111', 4, 1),
(3, 'NAIK VARAD ', 'naikvarad@gmail.com', '9856478547', '', '1111', 2, 1),
(4, 'Dhananjay Korde', 'dhananjaykorde@gmail.com', '9857478997', '', '1111', 2, 1),
(5, 'Ganesh Gudewar', 'ganeshgudewar@gmail.com', '6587474575', '', '1111', 3, 1),
(6, 'Ankit Shingote', 'ankitshingote@gmail.com', '7620238728', '', '1111', 1, 1),
(7, 'Aarya Dolas', 'aaryadolas@gmail.com', '8999628473', '', '1234', 1, 1),
(8, 'Pavan Rathod', 'pavanrathod@gmail.com', '9921409098', '', '1111', 1, 1),
(9, 'Dipak Jawkar', 'dipakjawkar@gamil.com', '9847568414', '', '2222', 1, 1),
(10, 'Onkar Jadhav', 'onkarjadhav@gmail.com', '7666238475', '', '3333', 1, 1),
(11, 'Rushi Ingale', 'rushiingale@gmail.com', '7887985874', '', '1111', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_teacher`
--

CREATE TABLE `tbl_teacher` (
  `teacher_id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact` varchar(20) NOT NULL,
  `address` varchar(300) NOT NULL,
  `password` varchar(50) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_teacher`
--

INSERT INTO `tbl_teacher` (`teacher_id`, `name`, `email`, `contact`, `address`, `password`, `flag`) VALUES
(1, 'Dr.S.M.Patil', 'smpatil@gmail.com', '9766747908', 'test data', '8888', 1),
(2, 'Mr.S.G.Patil', 'sgpatil@gmail.com', '9932203037', 'test data', '8888', 1),
(3, 'Mr.S.P.Gunjal', 'spgunjal@gmail.com', '8975435480', 'test data', '8888', 1),
(4, 'Mr.B.C.Tandale', 'bctandale@gmai.com', '8805048185', 'test data', '8888', 1),
(5, 'Mr.S.S.Chavan', 'sschavan@gmail.com', '9921409098', 'test data', '8888', 1),
(6, 'Mr.S.L.Tambe', 'sltambe@gmail.com', '7862238728', 'test data', '8888', 1),
(7, 'Mr.R.Phadtare', 'rphadtare@gmail.com', '7858984785', 'test data', '8888', 1),
(8, 'Mrs.C.P.Lachake', 'cplachake@gmail.com', '9685741254', 'test data', '8888', 1),
(9, 'Mr.R.C.Bhaganagare', 'rcbhaganagre@gmail.com', '7620874257', 'test data', '8888', 1),
(10, 'Mrs.R.M.Thadi', 'rmthadi@gmail.com', '7666328548', 'test data', '8888', 1),
(11, 'Mrs.K.S.Patil', 'kspatil@gmail.com', '78689845745', 'test data', '8888', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_technology`
--

CREATE TABLE `tbl_technology` (
  `tech_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `technology` varchar(100) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_technology`
--

INSERT INTO `tbl_technology` (`tech_id`, `course_id`, `technology`, `flag`) VALUES
(1, 2, 'Drawing', 1),
(2, 1, 'Java', 1),
(3, 2, 'Auto CAD', 1),
(4, 3, 'Max 3D Design', 1),
(5, 1, 'PHP', 1),
(6, 1, '.Net', 1),
(7, 2, '2D/3D Design', 1),
(8, 1, 'Other', 1),
(9, 2, 'Other', 1),
(10, 4, 'python', 1),
(11, 4, 'core java', 1),
(12, 1, 'AI', 1),
(13, 1, 'Data Science', 1),
(14, 4, 'cloud', 1),
(15, 4, 'Other', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_upload_previous_project`
--

CREATE TABLE `tbl_upload_previous_project` (
  `previous_project_id` int(11) NOT NULL,
  `academic_id` int(11) NOT NULL,
  `technology_id` int(11) NOT NULL,
  `project_name` varchar(100) NOT NULL,
  `project_file` varchar(100) NOT NULL,
  `flag` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_upload_previous_project`
--

INSERT INTO `tbl_upload_previous_project` (`previous_project_id`, `academic_id`, `technology_id`, `project_name`, `project_file`, `flag`) VALUES
(1, 9, 2, 'online project submission portal', 'hpc unit 2.pdf', 0),
(2, 9, 2, 'online project submission portal', 'Unit Test_1_Deep Learning.pdf', 1),
(3, 9, 2, 'Skin Cancer Detection', 'Synopsis_.pdf', 1),
(4, 9, 5, 'Farmkart - Directly From Farm', 'Synopsis_.pdf', 1),
(5, 9, 6, 'Covid-19 Analytical TimelineCovid-19 Analytical Timeline', 'Synopsis_.pdf', 1),
(6, 9, 2, 'Music Player Based on Human Emotion', 'Synopsis_.pdf', 1),
(7, 9, 12, 'Travel Chatbot', 'Synopsis_.pdf', 1),
(8, 8, 6, 'Offline Signature Verification', 'Synopsis_.pdf', 1),
(9, 8, 5, 'Smart Waste Management System ', 'Synopsis_.pdf', 1),
(10, 8, 2, ' E-Challan Generation System Using ANPR E-Challan Generation System Using ANPR', 'Synopsis_.pdf', 1),
(11, 8, 2, 'Natural Language Text to SQL Queries using ML', 'Synopsis_.pdf', 1),
(12, 8, 6, 'Apparel Recomendation System', 'Synopsis_.pdf', 1),
(13, 8, 2, 'Smart Water Quality Monitoring And Distribution System', 'Synopsis_.pdf', 1),
(14, 8, 10, 'Stock Closing Price Prediction ', 'Synopsis_.pdf', 1),
(15, 8, 12, 'ALLY: AN INTELLIGENT VIRTUAL ASSISTANT USING AI', 'Synopsis_.pdf', 1),
(16, 8, 2, 'Crime Analysis,Detection and Prediction in Smart City', 'Synopsis_.pdf', 1),
(17, 8, 2, 'Sign Language Detection', 'Synopsis_.pdf', 1),
(18, 7, 12, 'Leaf Disease Detection Using Deep Learning Algorithm', 'Synopsis_.pdf', 1),
(19, 7, 2, 'Women Safety App', 'Synopsis_.pdf', 1),
(20, 7, 6, 'Intelligent Health Assistance Using CNN', 'Synopsis_.pdf', 1),
(21, 7, 13, 'Winning Match Prediction System Using Machine Learning', 'Synopsis_.pdf', 1),
(22, 7, 5, 'E-Voting System Using Etherium Blockchain Technology', 'Synopsis_.pdf', 1),
(23, 7, 13, 'E-Learning Platform Using Cloud Computing', 'Synopsis_.pdf', 1),
(24, 7, 2, 'Cryptocurrency Tracker', 'Synopsis_.pdf', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_video`
--

CREATE TABLE `tbl_video` (
  `video_id` int(11) NOT NULL,
  `name` varchar(500) NOT NULL,
  `thumbnail` varchar(500) NOT NULL,
  `path` varchar(500) NOT NULL,
  `flag` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_video`
--

INSERT INTO `tbl_video` (`video_id`, `name`, `thumbnail`, `path`, `flag`) VALUES
(1, 'REVERSE ENGINEERING', '1.jpg', 'https://www.youtube.com/embed/6N89l_KB5Do', 1),
(2, 'JIGS & FIXTURE DESIGN', '2.jpg', 'https://www.youtube.com/embed/vjctDWqeWBg', 1),
(3, 'PRODUCT DESIGN', '3.jpg', 'https://www.youtube.com/embed/3u4-5iyCrgc', 1),
(4, '3D MODELLING', '4.jpg', 'https://www.youtube.com/embed/PATjFCS0WkY', 1),
(5, 'Update Only Name', '17.jpg', 'https://www.youtube.com/embed/wPE_X6cg3dM', 1),
(6, 'New Video', '5.jpg', 'https://www.youtube.com/embed/d9AyJQezqFI', 1),
(7, 'Well Done', '', 'https://www.youtube.com/embed/OHPegCCez10', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_about_details`
--
ALTER TABLE `tbl_about_details`
  ADD PRIMARY KEY (`detail_id`);

--
-- Indexes for table `tbl_about_information`
--
ALTER TABLE `tbl_about_information`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_academic_year`
--
ALTER TABLE `tbl_academic_year`
  ADD PRIMARY KEY (`academic_id`);

--
-- Indexes for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`aid`);

--
-- Indexes for table `tbl_assign_technology_teacher`
--
ALTER TABLE `tbl_assign_technology_teacher`
  ADD PRIMARY KEY (`assign_id`);

--
-- Indexes for table `tbl_client_portfolio`
--
ALTER TABLE `tbl_client_portfolio`
  ADD PRIMARY KEY (`client_id`);

--
-- Indexes for table `tbl_contact`
--
ALTER TABLE `tbl_contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_course`
--
ALTER TABLE `tbl_course`
  ADD PRIMARY KEY (`course_id`);

--
-- Indexes for table `tbl_home_information`
--
ALTER TABLE `tbl_home_information`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_project_group`
--
ALTER TABLE `tbl_project_group`
  ADD PRIMARY KEY (`group_id`);

--
-- Indexes for table `tbl_project_registration`
--
ALTER TABLE `tbl_project_registration`
  ADD PRIMARY KEY (`registration_id`);

--
-- Indexes for table `tbl_project_submit`
--
ALTER TABLE `tbl_project_submit`
  ADD PRIMARY KEY (`submission_id`);

--
-- Indexes for table `tbl_services`
--
ALTER TABLE `tbl_services`
  ADD PRIMARY KEY (`service_id`);

--
-- Indexes for table `tbl_service_details`
--
ALTER TABLE `tbl_service_details`
  ADD PRIMARY KEY (`detail_id`);

--
-- Indexes for table `tbl_slider`
--
ALTER TABLE `tbl_slider`
  ADD PRIMARY KEY (`slider_id`);

--
-- Indexes for table `tbl_student`
--
ALTER TABLE `tbl_student`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `tbl_teacher`
--
ALTER TABLE `tbl_teacher`
  ADD PRIMARY KEY (`teacher_id`);

--
-- Indexes for table `tbl_technology`
--
ALTER TABLE `tbl_technology`
  ADD PRIMARY KEY (`tech_id`);

--
-- Indexes for table `tbl_upload_previous_project`
--
ALTER TABLE `tbl_upload_previous_project`
  ADD PRIMARY KEY (`previous_project_id`);

--
-- Indexes for table `tbl_video`
--
ALTER TABLE `tbl_video`
  ADD PRIMARY KEY (`video_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
