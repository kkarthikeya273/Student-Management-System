# AWS cloud deployment guide

This project is cloud-ready, but it is **not deployed to AWS automatically**. You must create/configure the AWS resources in your own account. The app supports:

- **Amazon EC2**: host Apache Tomcat and the Java web application.
- **Amazon RDS for MySQL**: managed student database. The existing `DB_URL`, `DB_USER`, and `DB_PASSWORD` environment variables connect to RDS.
- **Amazon S3**: optional private document storage. The dashboard upload form sends PDF/JPG/PNG files (maximum 5 MB) to the configured bucket. Objects are stored under `student-documents/` with server-side encryption.
- **AWS IAM**: grant the EC2 instance role only `s3:PutObject` access to the required bucket prefix. The AWS SDK uses the default credential provider chain; do not put access keys in source code.
- **Amazon CloudWatch**: collect Tomcat `catalina.out` using the CloudWatch agent configuration in `deployment/aws/cloudwatch-agent.json`.

## 1. Create the database (RDS)

1. Create an Amazon RDS for MySQL database in the same VPC as the EC2 instance.
2. Configure the RDS security group to allow MySQL port 3306 **only from the EC2 application's security group**. Do not expose the database publicly.
3. Run `database.sql` against the RDS endpoint using MySQL Workbench or the MySQL command-line client.
4. Set `DB_URL` to `jdbc:mysql://YOUR-RDS-ENDPOINT:3306/student_management?useSSL=true&serverTimezone=UTC`, and set `DB_USER` and `DB_PASSWORD` on the EC2/Tomcat runtime.

## 2. Create a private S3 bucket

1. Create a bucket in your selected AWS region. Keep **Block all public access** enabled.
2. Enable default bucket encryption (SSE-S3 or stronger) and consider versioning and lifecycle rules.
3. Set `S3_BUCKET` to the bucket name and `AWS_REGION` to its region.
4. Attach an EC2 IAM instance role containing the policy in `deployment/aws/s3-upload-policy.json`. Replace the bucket placeholder. The policy grants upload only; it does not grant public access or downloads.

## 3. Deploy the Java application to EC2

1. Launch a supported Linux EC2 instance in the VPC. Allow inbound HTTPS (443) from intended users. Restrict SSH (22) to your own IP.
2. Install JDK 17 and Apache Tomcat 10.1+.
3. Build the WAR on a machine with Maven: `mvn clean package`.
4. Copy `target/student-management-system.war` to Tomcat's `webapps/` directory and start/restart Tomcat.
5. Configure the environment variables listed in `.env.example` in the Tomcat service environment. Do not commit real passwords or AWS keys.
6. Put the application behind HTTPS (for example, an Application Load Balancer with an ACM certificate). Configure secure cookies and production-grade authentication before public use.

## 4. CloudWatch logs

Install the Amazon CloudWatch Agent on EC2, apply `deployment/aws/cloudwatch-agent.json`, and give the EC2 role permission to create/write the configured log group and streams. Confirm that `/opt/tomcat/logs/catalina.out` is the actual Tomcat log path on your instance; adjust it if your installation uses another path.

## 5. Verify the cloud features

- Log in to the deployed app and add/list/update/delete a student. The records should persist in RDS.
- Upload a small PDF/JPG/PNG from the dashboard. Confirm the object appears in the private S3 bucket under `student-documents/`.
- Check the CloudWatch log group for Tomcat logs and upload events.

## Security notes

This is an educational portfolio project, not production-ready software. Before real student data is used, implement password hashing and a proper identity provider, CSRF protection, authorization roles, HTTPS-only secure session cookies, audit logging, data retention controls, backups, malware scanning for uploaded files, and stricter file-content validation. Do not upload real student personal data to a demo deployment. Never commit credentials, database dumps containing personal data, AWS access keys, or `.env` files.
