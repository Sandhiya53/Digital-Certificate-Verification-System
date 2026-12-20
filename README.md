# Digital Certificate Verification System

## Project Description
The Digital Certificate Verification System is a Java-based web application used to verify whether a certificate is genuine or fake.

This system checks the certificate ID stored in the MySQL database and displays the certificate details and verification status.

## Problem Statement
Nowadays, fake certificates and duplicate mark sheets are increasing. It is difficult to identify whether a certificate is original or fake. This project provides a simple solution to verify certificates.

## Objectives
- To verify genuine and fake certificates.
- To store certificate details securely.
- To reduce certificate fraud.
- To provide quick and easy certificate verification.

## Technologies Used
- Java
- HTML
- CSS
- Java Servlet
- JDBC
- MySQL
- Apache Tomcat
- NetBeans IDE

## Modules
1. Admin Module
2. Certificate Upload Module
3. Certificate Verification Module
4. Database Management Module

## Working Process
1. Admin stores certificate details in the database.
2. Each certificate has a unique Certificate ID.
3. Users enter the Certificate ID.
4. The system checks the ID in the MySQL database.
5. If the ID exists, the certificate is displayed as VALID.
6. Otherwise, it is displayed as INVALID.

## Database
Database Name: `certificate`

Table Name: `certificate`

Fields:
- cert_id
- student_name
- course
- status

## Expected Outcome
The system helps users easily verify certificates and reduces the risk of fake certificates.

## Project Developed By
- Sandhiya R
- Yogitha Lakshmi S

## Future Enhancement
- QR Code-based certificate verification.
- Online certificate verification.
- Improved security and authentication.
- 
