# Design Document

By Bishesh Pradhananga

Video overview: https://youtu.be/J821NpSXWbs?si=awuK2OkBS6kdI-WK

## Scope

In this section you should answer the following questions:

* What is the purpose of your database?
The world is driving into the age of AI. So,I decided to make a database that connects people, AI, organizations. Through this database, the trend of AI usage can be clearly visualized and we can clearly conclude where the age of AI is heading next. How in real time, the popularity of AI is rapidly increasing and how this is going to shape the future and the economic condition of the world we are living in.

* Which people, places, things, etc. are you including in the scope of your database?
**People**:The people who use the AI and those who work in related AI companies.
**Organizations**:The organizations which founded the AI applications and in which people currently work in.
**Ai_apps**:The AI applications developed till this date.
**Employment**:The people who work in related AI companies.
**People_ai**:The people who use the AI.

* Which people, places, things, etc. are *outside* the scope of your database?
**Categories**:A dedicated categories table for AI apps.
**Founder**:The people who founded the AI organization.
**Revenue**:The total profit made by the AI company in the past years.
**Historical Changes**:The updates the AI apps went through.
**Structure**:The structure of the AI company's departments are not included.

## Functional Requirements

In this section you should answer the following questions:

* What should a user be able to do with your database?
A user should be able to see the various AI applications in the modern date. They should be able to see the total users in the AI applications and the number of growing organizations. They should be able to derive a sense of where the AI is heading and which are the top AI companies in this current age. They should also be able to get an estimate of how rapidly AI is going to boom or decline. And they should be able to make some sort of line graphs regarding the most used AI apps in the current day and age. They should also be able to see the total number of employees in a certain company.

* What's beyond the scope of what a user should be able to do with your database?
A user wont be able to see the requirements for applying to an AI company. They won't be able to derive a concrete estimate of what the AI apps usage has been in all the years. They wont be able to access the financial transaction of the companies and derive a sense of where the company is heading towards economically. They should not be able to modify the database.

## Representation

### Entities

In this section you should answer the following questions:

* Which entities will you choose to represent in your database?
**People**:The people who use the AI and those who work in related AI companies.
**Organizations**:The organizations which founded the AI applications and in which people currently work in.
**Ai_apps**:The AI applications developed till this date.
**Employment**:The people who work in related AI companies.
**People_ai**:The people who use the AI.

* What attributes will those entities have?
**People**:id,first_name,last_name,email,ai_apps_id
**Organizations**:id,name,date,country,location,website
**ai_apps**:id,name,categories,description,released_date,org_id
**employment**:id,people_id,org_id,start_date,end_date
**people_ai**:id,person_id,ai_id

* Why did you choose the types you did?
**INTEGER**: For integer values (numbers)
**TEXT**: For strings and dates

* Why did you choose the constraints you did?
**NOT NULL**:So that users are not able to enter nothing as a value for a column.
**PRIMARY KEY**:To uniquely identify records and to link tables by using it as a foreign key in other tables.
**FOREIGN KEY**:To establish relationship between tables and columns.

### Relationships

In this section you should include your entity relationship diagram and describe the relationships between the entities in your database.
![ERD](ERD.jpg)
The people can use multiple ai applications. Similarly, the AI applications can have multiple users. The people_ai is a junction table that joins people and the AI applications. Moreover, there can be zero or multiple people from the people table who are or were employees in the AI organizations. But each employment opportunity is only for a single person. Similary an organization will have mutiple employment opportunities for the people. But each employment opportunity is unique to an organization. The employment table is a junction table between people and organizations. And lastly, an organization can have one or multiple AI applications but the AI applications have only a single organization.

## Optimizations

In this section you should answer the following questions:

* Which optimizations (e.g., indexes, views) did you create? Why?
I created views so that users will be able to easily extract information regarding frequently queried materails.
Similarly, I created indexes so that running those queries and extracting information would be faster.

## Limitations

In this section you should answer the following questions:

* What are the limitations of your design?
My design does not include the no of users that the AI applications has each year. Similary, all the column constraints are not included in my design. Moreover, the design does not include indexes for a vast range of possible information extraction that the user mmight do using the select statements. In addition to that, my design does not do the job of adding ai_id to the peoples table very well(the id must be given and not automatically added when the user is added to the peoples table).My design also does not have a dedicated revenues table which wouldve represented the current condition of the AI companies.

* What might your database not be able to represent very well?
My database wont be able to represent the AI app users each year for different AI's. Similary my database also doesnt represent the total revenue of the AI companies. In addition to that, my database wont be able to represent concretely the rise of AI with exact numbers. Similary, it does not represent the underlying departments of the AI companies and the requirements for applying in those companies.
