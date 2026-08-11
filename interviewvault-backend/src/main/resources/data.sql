-- Auto-generated from interviewvault database (dummy data).
-- Safe startup seed: duplicate-safe and no session-level search_path changes.
-- Runs on Spring Boot startup as data.sql.

--
-- PostgreSQL database dump
--


-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4


--
-- Data for Name: companies; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (1, 'Amazon is an e-commerce and cloud computing company its provides variety of services', 'https://logo.clearbit.com/amazon.com', 'Amazon') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (3, 'Clarivate mainly asks DSA (Arrays, Strings, HashMap, Two Pointers, Sliding Window, Stack, Queue, Linked List, Binary Search, Trees, Sorting), Core Java, Collections, Java 8, Spring Boot, JPA, SQL, REST APIs, Git, and project-related questions.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcST4c3vpUXX3OWB96WRJ9jk2mFkGS1NTOlZp1HG80c05w&s', 'Clarivate') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (4, 'The interview process usually includes a coding round, technical interview, and HR interview. The coding round contains easy to medium-level DSA questions on arrays, strings, linked lists, searching, sorting, stacks, queues, and hash maps. The technical interview focuses on Core Java, SQL, DBMS, Operating Systems, Computer Networks, and project-based questions', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSUB30zcS-o0CeEU1b0j-RvgtqGw1m4ryHSkEJ4ZZeHmw&s=10', 'Cognizant') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (5, 'The interview process includes a coding round, technical interview, and HR interview. The coding round focuses on basic DSA topics like arrays, strings, linked lists, searching, and sorting. The technical interview covers Core Java, SQL, DBMS, Operating Systems, Computer Networks, and project-related questions. Overall, the difficulty level is Easy to Medium', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ10sQH1AScUWg4_XnRjrFjbI4L3-1sQzd2MTJhGZ2qsQ&s=10', 'IBM') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (7, 'The interview typically includes an Online Assessment, coding rounds, technical interview, behavioral interview, and HR discussion. Coding rounds focus on medium to hard DSA problems, while the technical interview covers Core Java, OOP, SQL, DBMS, OS, CN, Git, and project discussions. Behavioral interviews assess problem-solving, teamwork, communication, and ownership. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvJKMB0WpI6VgqCCjWXWCrcS7IAtVtaQcFWJ9C6suI2Q&s=10', 'Atlassian') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (8, 'The interview usually includes coding, technical, and HR rounds. Coding focuses on medium to hard DSA problems, while the technical interview covers Core Java, OOP, SQL, DBMS, OS, CN, and project discussions. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzdyKxjRH-AT_HBheTRx9JVkyyGm7aiO5aNc_fjeV_sA&s=10', 'CRED') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (9, 'The interview typically includes an aptitude/coding round, technical interview, and HR interview. The coding round focuses on easy to medium-level DSA problems, while the technical interview covers Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, and project discussions. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgFR4-4N08kAc5teshACfGJqveIml2rMVe0mJhAiq7Ow&s=10', 'Capgemini') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (10, 'The interview typically includes an aptitude/coding round, technical interview, and HR interview. The coding round focuses on easy to medium-level DSA problems, while the technical interview covers Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, and project discussions. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5jnh2L7T7i5tAUPW_f4RvcFJosKSFne0sJFod18sPFw&s=10', 'Deloitte') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (11, 'The interview typically includes a coding round, technical interview, and HR interview. The coding round focuses on medium-level DSA problems, while the technical interview covers Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, and project discussions. Overall, the interview difficulty is Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStewIjHYa5FYivp-GxXbhKLBH9ztCmM5J6rndkfVC3jw&s=10', 'DeltaX') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (12, 'The interview typically includes an aptitude/coding round, technical interview, and HR interview. The coding round focuses on easy to medium-level DSA problems, while the technical interview covers Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, and project discussions. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTf_rAjOoQvmkXawhlPrXDysbezE3Pam1VrJo4F38f6aA&s=10', 'EY') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (13, 'The interview typically includes an Online Assessment, coding rounds, technical interview, and HR interview. The coding rounds focus on medium to hard DSA problems, while the technical interview covers Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, System Design (for experienced roles), and project discussions. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQEs_v_i9L4U3-ZfLeKY-rzSo2T2XRrwL-xpq-gDbOlng&s', 'Flipkart') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (14, 'The interview typically starts with an Online Assessment containing coding, aptitude, and Computer Science MCQs, followed by 2â€“4 technical interviews and an HR/behavioral round. The technical interviews strongly focus on medium to hard DSA, Core Java, DBMS, Operating Systems, Computer Networks, SQL, problem-solving, and in-depth project discussions. Overall, the interview difficulty is Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfWTEv5G_CSp_D3vWnXpjR2x06DsJb6GIK1vazEm6WNw&s', 'Goldman Sachs') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (15, 'The interview typically includes an Online Assessment, 3â€“5 technical coding rounds, a Googleyness (behavioral) interview, and an HR/recruiter discussion. The coding rounds focus on medium to hard DSA (especially trees, graphs, DP, and algorithms), while technical rounds evaluate problem-solving, coding approach, Core CS fundamentals, and project discussions. Overall, the interview difficulty is Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHbXBWVZZyY6hqS3E51jdC_E1MNbPRBgvHbszgEA7nSg&s=10', 'Google') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (16, 'The interview typically includes an Online Assessment, Technical Interview, and HR Interview. The technical round focuses on Core Java, OOP, SQL, DBMS, OS, Computer Networks, basic DSA, coding fundamentals, and project discussions, while the HR round evaluates communication, teamwork, and willingness to learn. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUIMcsIgyd_qt5HysxG9YoKYvOE9bdFwDIZ7s-VFP_JA&s=10', 'HCL') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (17, 'The interview typically includes an Online Assessment (aptitude, reasoning, verbal, pseudocode, and coding), followed by a Technical Interview and an HR Interview. The technical round focuses on Core Java, OOP, SQL, DBMS, basic DSA, projects, and problem-solving, while the HR round evaluates communication, confidence, and career goals. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtCUNalo9987Kel3GJx15EJf0VjgsneoK47JHhdt-2lw&s=10', 'Infosys') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (18, 'The interview typically includes an Online Assessment (coding + aptitude), followed by 2â€“3 technical interviews and an HR/behavioral round. The technical interviews focus on DSA, Core Java, OOP, SQL, DBMS, OS, Computer Networks, and project discussions, with strong emphasis on coding and problem-solving. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqAkgDUv8emFy0JihZC1M-d_5yVF1k1XWCzjTP07HA4g&s=10', 'J.P. Morgan Chase') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (19, 'The interview typically includes an Online Assessment, coding rounds, hackathon/machine coding, technical interviews, and an HR/behavioral round. The focus is on medium to hard DSA, problem-solving, Computer Science fundamentals (OS, DBMS, CN), and project discussions, with strong emphasis on coding approach and logical thinking. Overall, the interview difficulty is Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRj1lQ7ml46XCa_iG80NcdrzTyES0Djy1adQ6vEcvjJgw&s=10', 'Juspay') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (20, 'The interview typically includes an Online Assessment (aptitude, technical MCQs, and coding), followed by a Technical Interview and an HR Interview. The technical round focuses on Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, basic DSA, and project discussions. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxofF5e0B8XZitL5R8Zc6-28ykmK5KqIE7g0oemgBFHw&s=10', 'LTIMindtree') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (21, 'The interview typically includes an Online Assessment, 3â€“4 technical coding rounds, a system design round (for experienced roles), and an HR/behavioral interview. The interviews focus heavily on DSA, problem-solving, Core CS fundamentals (OS, DBMS, CN), coding approach, and project discussions, with behavioral questions based on collaboration and leadership. Overall, the interview difficulty is Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT24biC_n_zokNcI0UptspuVGTZ8NcKeC2l0qQXjSm8Rg&s=10', 'Microsoft') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (22, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and a behavioral/HR interview. The technical rounds focus on DSA, Core Java, DBMS, Operating Systems, Computer Networks, database concepts (especially MongoDB), system design (role-dependent), and project discussions. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQHVtprKiuBiIItehYquQpD4Hgf4ccYSbi_EVOS2YeJg&s=10', 'MongoDB') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (23, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and an HR interview. The technical rounds focus on DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, and project discussions, with strong emphasis on problem-solving and coding skills. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQwZ2nKS3RuHotcvdrlV5PPnrVlmAj3qw8K37WbWmbNJw&s=10', 'Myntra') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (24, 'The interview typically includes an Online Assessment, Technical Interview, and HR Interview. The technical round focuses on Core Java/C++, OOP, DBMS, SQL, Operating Systems, Computer Networks, basic DSA, and project discussions, with emphasis on networking fundamentals and problem-solving. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRvL0dGS_mzSwUAtcVhBduUTzhhndP4WWvD0XDafCHGaQ&s=10', 'Nokia') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (25, 'The interview typically includes an Online Assessment, 2â€“3 technical interviews, and an HR interview. The technical rounds focus on DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, and project discussions, with coding and problem-solving playing a major role. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBLl88meInqKxDj-4nEbLyRbro-9D8IFIpfhJ_e2Eh1Q&s=10', 'Oracle') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (26, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and an HR/behavioral interview. The technical rounds focus on DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, REST APIs, and project discussions, with strong emphasis on coding, problem-solving, and real-world scenarios. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRO2E1I_9Ls8IcgY_6LNk_3XnesCLBxIsmpOhapGI6Bg&s=10', 'PayPal') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (27, 'The interview typically includes an Online Assessment, technical interviews, and an HR interview. The technical rounds focus on DSA, C/C++ or Java, OOP, Operating Systems, Computer Networks, DBMS, computer architecture, and project discussions, with emphasis on problem-solving and core CS fundamentals. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTkzmnPSKa0hFUhm76nghOzcrI594drTjRs17E83KK5tQ&s=10', 'Qualcomm') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (28, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and an HR interview. The technical rounds focus on DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, REST APIs, Cloud basics, and project discussions, with emphasis on coding and problem-solving. Overall, the interview difficulty is Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcYt83Ygj1QT9Y-sfophCQ0Zh5ZnKN4-difVcI81atmw&s=10', 'SAP') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (29, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and a behavioral/HR interview. The technical rounds focus on DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, REST APIs, and project discussions, with strong emphasis on coding, problem-solving, and CS fundamentals. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRvcu-ssi7B0rjqlAygu-VF2xqvx9YyLuCpa8KREcm92w&s', 'Salesforce') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (30, 'The interview typically includes an Online Assessment (aptitude, reasoning, technical MCQs, and basic coding), followed by a Technical Interview and an HR Interview. The technical round focuses on Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, basic DSA, and project discussions. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_w7WvuKXa8SmQSTEemfchATEYB8HqpGAACe4T_MsntQ&s=10', 'Tech Mahindra') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (31, 'The interview typically includes an Online Assessment (aptitude, reasoning, verbal, coding, and technical MCQs), followed by a Technical Interview and an HR Interview. The technical round focuses on Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, basic DSA, and project discussions. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTltJNrW4ozmXiF0oqVki84niaYcp_7QgeC0W4tkHT8Fg&s', 'Wipro') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (32, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and a behavioral/HR interview. The technical rounds focus heavily on medium to hard DSA, problem-solving, Core Java, OOP, DBMS, Operating Systems, Computer Networks, and project discussions, with system design for experienced roles. Overall, the interview difficulty is Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRTCixq9PHOBX_X8bdzHzsw-xRGvi8M8iD7BquE3sF5w&s=10', 'Uber') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (33, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and an HR/behavioral interview. The technical rounds focus on medium to hard DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, and project discussions, with system design for experienced roles. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKQKkRUJa9ptNqNdLy7nam29ZRd4EXBCwo3PR0aCg90Q&s=10', 'Walmart labs') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (34, 'The interview typically includes an Online Assessment (aptitude, technical MCQs, and coding), followed by a Technical Interview and an HR Interview. The technical round focuses on Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, basic DSA, and project discussions. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTcP6rv9JRBj692IP6KBCzVHN_1GkEtCAXxH7RZnIfRfA&s=10', 'Persistent') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (35, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and a behavioral/HR interview. The technical rounds focus on medium to hard DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, REST APIs, and project discussions, with strong emphasis on coding and problem-solving. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSWp-88IZFoU4QS27CdmkN3sMwkddfC4f7V7WbcQCs9ZQ&s=10', 'RazorPay') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (36, 'The interview typically includes an Online Assessment (aptitude, reasoning, verbal, coding, and technical MCQs), followed by a Technical Interview and an HR Interview. The technical round focuses on Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, basic DSA, and project discussions. Overall, the interview difficulty is Easy.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQjB37PD4NYNDiKhunnHdlGw7vlXSXL-y1yg9_nODhpgA&s=10', 'Tata Consultant Services') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (37, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and an HR/behavioral interview. The technical rounds focus on medium to hard DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, REST APIs, and project discussions, with strong emphasis on coding and problem-solving. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTW3ZGpZ6lu8nCfqUdtt58xtoOc9xO0IwZa5-R4MB2HSw&s=10', 'Zomato') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (38, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and an HR/behavioral interview. The technical rounds focus on medium to hard DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, System Design (role-dependent), REST APIs, and project discussions. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTQF404eSs4wSLjo0ceYf7fZjh4zvO4lsIlBvXvx78y3Q&s=10', 'Swiggy') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (39, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and an HR/behavioral interview. The technical rounds focus on medium to hard DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, system design (role-dependent), and project discussions. Overall, the interview difficulty is Medium to Hard', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgctxRuBuJj5fR_5qJ-lY6pA7YZYUsczfK5u4PEsyCFg&s', 'Adobe') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (40, 'The interview typically includes an Online Assessment, technical interviews, and an HR/behavioral round. The technical rounds focus on DSA, Core Java/C++, OOP, Operating Systems, Computer Networks, DBMS, networking concepts, and project discussions. Overall, the interview difficulty is Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS73gMB1TUhH6ZpYHE3Jvs9OlE_dEO2LK0yBqL6O75Rdw&s=10', 'Cisco') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (41, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and a behavioral/HR round. The coding rounds focus on hard DSA, algorithms, problem-solving, and mathematical thinking, while technical interviews cover Core Java, OOP, DBMS, OS, CN, system design (role-dependent), and projects. Overall, the interview difficulty is Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlNr5xDINmXwFWgqVmvHHc18v0GOLwc8a1eaU4GEY0kw&s=10', 'DE Shaw') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (42, 'The interview typically includes an Online Assessment (aptitude, reasoning, verbal, coding, and technical MCQs), followed by a Technical Interview and an HR Interview. The technical round focuses on Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, basic DSA, and project discussions. Overall, the interview difficulty is Easy to Medium.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSucjQSLem8Vaj-cvv6Tql67XLdAHIk2E1rY64b2o5Plw&s=10', 'Accenture') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (43, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and an HR/behavioral interview. The technical rounds focus on medium to hard DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, REST APIs, and project discussions, with strong emphasis on coding and problem-solving. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-CgstwEgpTRfVCCOSL-mO2V32OjejjzrzDNbru1_YEw&s=10', 'MakeMyTrip') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (44, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and a behavioral/HR interview. The technical rounds focus on medium to hard DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, Low-Level Design (role-dependent), and project discussions. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRe_cjs2j6ThcZhkdJ1nmUIweeSaTxzFBg2dq0qGunHaw&s=10', 'Meesho') ON CONFLICT DO NOTHING;
INSERT INTO public.companies (company_id, description, logo_url, name) VALUES (45, 'The interview typically includes an Online Assessment, coding rounds, technical interviews, and an HR/behavioral interview. The technical rounds focus on medium to hard DSA, Core Java, OOP, SQL, DBMS, Operating Systems, Computer Networks, REST APIs, and project discussions, with emphasis on coding, problem-solving, and real-world scenarios. Overall, the interview difficulty is Medium to Hard.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSI5QyOfHWZAoVkR2rD7N7wTMUcloyr8px3-SYKFwLJEQ&s=10', 'Ola') ON CONFLICT DO NOTHING;


--
-- Data for Name: topics; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.topics (topic_id, description, name) VALUES (3, 'A String is a sequence of characters stored in contiguous memory locations, representing text or character data. Each character can be accessed using its index, making strings efficient for traversal and manipulation', 'String') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (4, 'Binary Search is a divide-and-conquer algorithm that efficiently searches for an element in a sorted array by repeatedly comparing the target with the middle element and eliminating half of the search space in each iteration, achieving a time complexity of O(log n)', 'Binary Search') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (5, 'A Linked List is a dynamic linear data structure made up of nodes, where each node contains data and a reference to the next node. It allows efficient insertion and deletion operations by updating pointers, but accessing an element requires sequential traversal, resulting in O(n) search time.', 'Linked List') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (6, 'Math in DSA is the application of mathematical concepts and algorithms to solve programming problems efficiently. It involves topics such as prime numbers, GCD, LCM, modular arithmetic, exponentiation, and number theory, which help optimize solutions and reduce time complexity in coding interviews', 'Math') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (7, 'A Hash Table is a data structure that stores data in key-value pairs using a hash function to map keys to indices. It enables average O(1) time complexity for search, insertion, and deletion, making it one of the most efficient data structures for fast data retrieval and lookups', 'Hash Table') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (8, 'Dynamic Programming is an algorithmic technique used to solve problems with overlapping subproblems and optimal substructure by storing the results of previously solved subproblems. This avoids redundant computations and improves efficiency, often reducing exponential time complexity to polynomial time complexity', 'Dynamic Programming') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (9, 'Sorting is the process of arranging data in a specific order, typically ascending or descending. It improves data organization and enables efficient searching and processing. Various sorting algorithms, such as Bubble Sort, Selection Sort, Insertion Sort, Merge Sort, Quick Sort, and Heap Sort, are used depending on the problem''s requirements and performance needs', 'Sorting') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (10, 'Depth-First Search (DFS) is a graph and tree traversal algorithm that explores nodes by going as deep as possible along each branch before backtracking. It uses recursion or a stack to visit all reachable nodes efficiently', 'Depth First Search') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (11, 'A Matrix is a two-dimensional data structure organized into rows and columns. Each element is accessed using its row and column indices, making matrices suitable for representing grid-based data and solving problems involving traversal, searching, dynamic programming, and graph algorithms', 'Matrix') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (12, 'Two Pointers is an algorithmic technique that uses two indices to traverse an array or string efficiently. By moving the pointers based on specific conditions, it reduces unnecessary computations and is widely used to optimize searching, pairing, and subarray problems', 'Two Pointer') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (13, 'A Stack is a linear data structure that follows the Last In, First Out (LIFO) principle, where the last inserted element is the first one to be removed. It supports operations such as push, pop, and peek, making it suitable for recursion, expression evaluation, backtracking, and syntax checking', 'Stack') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (14, 'A Queue is a linear data structure that follows the First In, First Out (FIFO) principle, where the first inserted element is the first one to be removed. It supports operations such as enqueue, dequeue, and front, making it suitable for scheduling, buffering, breadth-first search (BFS), and sequential data processing.', 'Queue') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (15, 'Breadth-First Search (BFS) is a graph and tree traversal algorithm that visits nodes level by level by exploring all neighboring nodes before moving to the next level. It uses a Queue to process nodes in FIFO order and is commonly used for shortest path problems in unweighted graphs', 'Breadth First Search') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (16, 'A Database is an organized collection of structured data managed by a Database Management System (DBMS). It stores data in tables and allows efficient storage, retrieval, updating, and deletion of information while ensuring data integrity, security, and consistency', 'Database') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (17, 'A Binary Search Tree (BST) is a binary tree in which each node contains at most two children, and for every node, all values in the left subtree are smaller while all values in the right subtree are greater. This ordered structure enables efficient searching, insertion, and deletion operations', 'Binary Search Tree') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (18, 'A Tree is a non-linear hierarchical data structure consisting of nodes connected by edges. It has a single root node, parent-child relationships, and leaf nodes. Trees are widely used to represent hierarchical data and support efficient searching, insertion, deletion, and traversal operations', 'Tree') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (19, 'Recursion is a programming technique in which a function repeatedly calls itself to solve a problem by dividing it into smaller subproblems. Every recursive solution consists of a base case to terminate the recursion and a recursive case that reduces the problem size until the base case is reached.', 'Recursion') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (20, 'A Greedy Algorithm is an optimization technique that constructs a solution by making the locally optimal choice at each step without revisiting previous decisions. It produces the optimal solution for problems that satisfy the greedy-choice property and optimal substructure.', 'Greedy') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (21, 'A Heap is a complete binary tree that satisfies the heap property, where every parent node is either greater than or equal to its children (Max Heap) or less than or equal to its children (Min Heap). It provides efficient access to the highest- or lowest-priority element and is widely used to implement priority queues', 'Heap') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (22, 'Sliding Window is an optimization technique that processes contiguous subarrays or substrings by maintaining a moving window using two pointers. Instead of recomputing values for every range, it expands or shrinks the window as needed, reducing the time complexity for many problems from O(nÂ²) to O(n)', 'Sliding Window') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (1, 'An Array is a linear data structure that stores elements of the same data type in contiguous memory locations. Each element is accessed using its index, providing constant-time access and making arrays one of the most efficient data structures for storing and processing sequential data.', 'Arrays') ON CONFLICT DO NOTHING;
INSERT INTO public.topics (topic_id, description, name) VALUES (23, 'A Trie (Prefix Tree) is a tree-based data structure used to efficiently store and search strings. Each node represents a character, and words are formed by traversing from the root to nodes marked as the end of a word. Tries provide efficient prefix-based searching and are widely used in autocomplete and dictionary applications.', 'Trie') ON CONFLICT DO NOTHING;


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.users (user_id, created_at, email, name, password_hash, role, provider) VALUES (1, '2026-07-15 10:56:36.044192', 'admin@interviewvault.com', 'Platform Admin', '$2a$10$SUMt3D2.gchsEX23zgyad.xrdmBs7H4hONyupv4riZ4ZvfzK767iK', 'ADMIN', 'LOCAL') ON CONFLICT DO NOTHING;
INSERT INTO public.users (user_id, created_at, email, name, password_hash, role, provider) VALUES (2, '2026-07-15 15:10:12.061863', 'pandari@gmail.com', 'Pandari', '$2a$10$gxbJZ.JtaMHOvJVIYt.TYumAqxk3geSGqruI4bgXOzaAV/UA5HtQa', 'STUDENT', 'LOCAL') ON CONFLICT DO NOTHING;
INSERT INTO public.users (user_id, created_at, email, name, password_hash, role, provider) VALUES (6, '2026-07-21 12:20:48.649253', 'pandaripaladi@gmail.com', 'Pandari Yadav', '', 'STUDENT', 'GOOGLE') ON CONFLICT DO NOTHING;
INSERT INTO public.users (user_id, created_at, email, name, password_hash, role, provider) VALUES (7, '2026-07-23 17:14:20.672379', 'pandariyadav@gmail.com', 'Pandari Paladi', '$2a$10$YcqqdT53Yl5TuyRtZ.LUzu8oPsIdCVifA5e9NT/jmTa6dnZYc9AAS', 'STUDENT', 'LOCAL') ON CONFLICT DO NOTHING;


--
-- Data for Name: questions; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (3, 'n == height.length
2 <= n <= 105
0 <= height[i] <= 104', '2026-07-20 12:08:43.706598', 'You are given an integer array height of length n. There are n vertical lines drawn such that the two endpoints of the ith line are (i, 0) and (i, height[i]).

Find two lines that together with the x-axis form a container, such that the container contains the most water.

Return the maximum amount of water a container can store.', 'HARD', 'https://leetcode.com/problems/container-with-most-water/', 'height = [1,8,6,2,5,4,8,3,7]', '49', '// public int maxArea(int[] height) {
//       int maxWater=Integer.MIN_VALUE;   ///set first max water is 0 0r less
//       for(int i=0;i<height.length;i++){ //// thise to get LEFT BOUNDARY OF CONTAINERA
//         for(int j=i+1;j<height.length;j++){ /// thise to get RIGHT BOUNDARY OF CONTAINER
//             int width = j-i;  //// to get WIDTH OF container
//            int  hight = Math.min(height[i],height[j]); ///to get lower height from left and right bndry
//             int area = width*hight; ////calculate area of container
//             maxWater=Math.max(maxWater,area); /// to get max water 
//         }
        
//       } 
//       return maxWater; 
//     }', 'APPROVED', 'Container with most water', '2026-07-20 17:56:22.027997', 1, 2, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (4, 'n == nums.length
1 <= n <= 5 * 104
-109 <= nums[i] <= 109', '2026-07-20 12:13:37.99665', 'Given an array nums of size n, return the majority element.

The majority element is the element that appears more than âŒŠn / 2âŒ‹ times. You may assume that the majority element always exists in the array.', 'EASY', 'https://leetcode.com/problems/majority-element/description/', 'nums = [3,2,3]', '3', 'class Solution {
    public int majorityElement(int[] nums) {
        HashMap<Integer,Integer> maj = new HashMap<>();
        for(int i=0;i<nums.length;i++){
            int ele = nums[i];
            if(maj.containsKey(ele)){
                maj.put(nums[i],maj.get(nums[i])+1);
            }
            else{
                maj.put(nums[i],1);
            }
        }
        for(int n : maj.keySet()){
            if(maj.get(n)>(nums.length)/2){
                return n;
            }
        }
        return -1;
    }
}', 'APPROVED', 'Majority Element', '2026-07-20 17:56:23.734411', 1, 1, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (6, 'The number of nodes in each linked list is in the range [1, 100].
0 <= Node.val <= 9
It is guaranteed that the list represents a number that does not have leading zeros.', '2026-07-20 18:04:59.186212', 'You are given two non-empty linked lists representing two non-negative integers. The digits are stored in reverse order, and each of their nodes contains a single digit. Add the two numbers and return the sum as a linked list.

You may assume the two numbers do not contain any leading zero, except the number 0 itself', 'MEDIUM', 'https://leetcode.com/problems/add-two-numbers/description/', 'l1 = [2,4,3], l2 = [5,6,4]', '[7,0,8]', 'class Solution {
    public ListNode addTwoNumbers(ListNode l1, ListNode l2) {
        ListNode dummy = new ListNode(0); // creating an dummy list
        ListNode curr = dummy; // intialising an pointer
        int carry = 0; // intialising our carry with 0 intiall
        // while loop will run, until l1 OR l2 not reaches null OR if they both reaches null. But our carry has some value in it. 
		// We will add that as well into our list
        while(l1 != null || l2 != null || carry == 1){
            int sum = 0; // intialising our sum
            if(l1 != null){ // adding l1 to our sum & moving l1
                sum += l1.val;
                l1 = l1.next;
            }
            if(l2 != null){ // adding l2 to our sum & moving l2
                sum += l2.val;
                l2 = l2.next;
            }
            sum += carry; // if we have carry then add it into our sum
            carry = sum/10; // if we get carry, then divide it by 10 to get the carry
            ListNode node = new ListNode(sum % 10); // the value we''ll get by moduloing it, will become as new node so. add it to our list
            curr.next = node; // curr will point to that new node if we get
            curr = curr.next; // update the current every time
        }
        return dummy.next; // return dummy.next bcz, we don''t want the value we have consider in it intially!!
    }
}', 'APPROVED', 'Add Two Numbers', '2026-07-20 18:04:59.186212', 1, 1, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (7, '1 <= strs.length <= 104
0 <= strs[i].length <= 100
strs[i] consists of lowercase English letters', '2026-07-20 22:08:18.23825', 'We are given an array of strings. Our task is to identify the strings that are anagrams of each other and place them into the same group. Two strings are considered anagrams if they contain the same set of characters with the same frequency, but the characters can appear in a different order. Every string should belong to exactly one group. Finally, we return all the groups of anagrams. The order of the groups, and the order of the strings within each group, does not matter', 'MEDIUM', 'https://leetcode.com/problems/group-anagrams/description/', 'Input: strs = ["eat","tea","tan","ate","nat","bat"]', 'Output: [["bat"],["nat","tan"],["ate","eat","tea"]]', 'class Solution {

    static class Node {
        Node[] children = new Node[26];
        List<String> words ;
        Node(){
            for(int i=0;i<26;i++){
                children[i]=null;
            }
            words=new ArrayList<>();
        }
    }
    static Node root;

    static void insertTrie(Node root,String originalStr , String sortedStr){
        Node cur = root;
        for(int i=0;i<sortedStr.length();i++){
            int idx = sortedStr.charAt(i)-''a'';
            if(cur.children[idx]==null){
                cur.children[idx]= new Node();
            }
            cur=cur.children[idx];
        }
        cur.words.add(originalStr);
    }

    static void dfs(Node root,List<List<String>> res){
        if(root.words.isEmpty()==false){
            res.add(root.words);
        }
        for(int i=0;i<26;i++){
            if(root.children[i]!=null){
                dfs(root.children[i],res);
            }
        }
    }
    
    public List<List<String>> groupAnagrams(String[] strs) {
        root = new Node();
    for(String str :strs){
        char [] chs = str.toCharArray();
        Arrays.sort(chs);
        String sortedStr = new String(chs);
        insertTrie(root,str,sortedStr);
    }
    List<List<String>> res = new ArrayList<>();
    dfs(root,res);
    return res;

    }
}', 'APPROVED', 'Group Anagrams', '2026-07-20 22:08:18.23825', 1, 1, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (8, 'nums1.length == m
nums2.length == n
0 <= m <= 1000
0 <= n <= 1000
1 <= m + n <= 2000
-106 <= nums1[i], nums2[i] <= 106', '2026-07-20 22:15:03.344542', 'Given two sorted arrays nums1 and nums2 of size m and n respectively, return the median of the two sorted arrays.

The overall run time complexity should be O(log (m+n)).', 'HARD', 'https://leetcode.com/problems/median-of-two-sorted-arrays/description/', 'Input: nums1 = [1,3], nums2 = [2]', 'Output: 2.00000
Explanation: merged array = [1,2,3] and median is 2.', 'class Solution {
    public double findMedianSortedArrays(int[] nums1, int[] nums2) {
        int m = nums1.length;
        int n = nums2.length;
        int[] merge = new int[m + n];
        int i=0;
        int j=0;
        int k=0;
        while( i < nums1.length && j < nums2.length){
            if(nums1[i] < nums2[j]){
                merge[k] = nums1[i];
                i++;
            }
            else{
                merge[k] = nums2[j];
                j++;
            }
            k++;
        }
        while(i < nums1.length){
            merge[k] = nums1[i];
            i++;
            k++;
        }
        while(j < nums2.length){
            merge[k] = nums2[j];
            j++;
            k++;
        }
        double median = 0.0;
        int len = merge.length;
        int mid = len/2;
        if(len % 2 == 1){
            median = merge[mid];
        }
        else{
            median = (merge[mid-1] + merge[mid]) / 2.0;
        }
        return median;
        
            
        
    }
}', 'APPROVED', 'Median of Two Sorted Arrays', '2026-07-20 22:15:03.344542', 1, 1, 4) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (9, 'The number of nodes in the list is the range [0, 5000].
-5000 <= Node.val <= 5000', '2026-07-20 22:28:14.698606', 'Given the head of a singly linked list, reverse the list, and return the reversed list', 'EASY', 'https://leetcode.com/problems/reverse-linked-list/description/', 'Input: head = [1,2,3,4,5]', 'Output: [5,4,3,2,1]
', 'class Solution {
    public ListNode reverseList(ListNode head) {
        ListNode node = null;

        while (head != null) {
            ListNode temp = head.next;
            head.next = node;
            node = head;
            head = temp;
        }

        return node;        
    }
}

think of these 4 steps:

Save the next node (temp = head.next)
Reverse the link (head.next = node)
Move the reversed-list pointer (node = head)
Advance to the next original node (head = temp)', 'APPROVED', 'Reverse Linked List', '2026-07-20 22:29:07.140312', 1, 2, 5) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (10, '-231 <= x <= 231 - 1', '2026-07-20 23:14:25.935951', 'Check whether the given number remains the same when its digits are reversed. If it is the same, return true; otherwise, return false', 'EASY', 'https://leetcode.com/problems/palindrome-number/description/', 'Input: x = 121', 'Output: true
Explanation: 121 reads as 121 from left to right and from right to left.', 'class Solution {
    public boolean isPalindrome(int x) {
        if(x<0){
            return false;
        }
        int num=x;
        int newNum=0;
        while(num>0){
            int dig = num%10;
            newNum = (newNum*10)+dig;
            num/=10;
        }
        return x==newNum;
    }
}

Explanation
Step 1: Check if the given number is negative. If it is negative, return false because negative numbers cannot be palindromes.

Step 2: Store the original number in a temporary variable (num) so that the original value remains unchanged for the final comparison.

Step 3: Initialize a variable (newNum) with 0 to store the reversed number.

Step 4: Extract the last digit of the number using the modulus (%) operator.

Step 5: Append the extracted digit to the reversed number by multiplying newNum by 10 and adding the extracted digit.

Step 6: Remove the last digit from the original number using integer division (/= 10).

Step 7: Repeat Steps 4â€“6 until all digits have been processed.

Step 8: Compare the reversed number with the original number. If both are equal, return true; otherwise, return false.', 'APPROVED', 'Palindrome Number', '2026-07-20 23:14:25.935951', 1, 1, 6) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (41, '1 <= intervals.length <= 104
intervals[i].length == 2
0 <= starti <= endi <= 104', '2026-07-22 16:31:29.013713', 'Given an array of intervals where intervals[i] = [starti, endi], merge all overlapping intervals, and return an array of the non-overlapping intervals that cover all the intervals in the input.', 'MEDIUM', 'https://leetcode.com/problems/merge-intervals/description/', 'Input: intervals = [[1,3],[2,6],[8,10],[15,18]]', 'Output: [[1,6],[8,10],[15,18]]
Explanation: Since intervals [1,3] and [2,6] overlap, merge them into [1,6].', 'class Solution {
    public int[][] merge(int[][] intervals) {
        // Sort intervals based on start time
        Arrays.sort(intervals, (a, b) -> Integer.compare(a[0], b[0]));

        List<int[]> merged = new ArrayList<>();
        int[] prev = intervals[0];

        for (int i = 1; i < intervals.length; i++) {
            // Overlap condition: current start <= previous end
            if (intervals[i][0] <= prev[1]) {
                // Merge intervals
                prev[1] = Math.max(prev[1], intervals[i][1]);
            } else {
                // No overlap, add previous interval to result
                merged.add(prev);
                prev = intervals[i];
            }
        }

        merged.add(prev); // Add the last interval
        return merged.toArray(new int[merged.size()][]);
    }
}

Approach

Step 1: Sort all intervals based on their starting time.

Step 2: Create a list merged to store the merged intervals.

Step 3: Initialize prev with the first interval, which will be used to compare with the remaining intervals.

Step 4: Traverse the remaining intervals one by one.

Step 5: Check if the current interval overlaps with the prev interval by comparing the current start time with the previous end time.

Step 6: If the intervals overlap, merge them by updating the end time of prev to the maximum of the two end times.

Step 7: If the intervals do not overlap, add the prev interval to the result list and update prev to the current interval.

Step 8: Continue this process until all intervals have been processed.

Step 9: Add the last interval stored in prev to the result list.

Step 10: Convert the list of merged intervals into a 2D array and return it.', 'APPROVED', 'Merge Intervals', '2026-07-22 16:40:31.799159', 1, 2, 9) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (38, NULL, '2026-07-22 16:23:05.344853', 'Table: Employee

+-------------+------+
| Column Name | Type |
+-------------+------+
| id          | int  |
| salary      | int  |
+-------------+------+
id is the primary key (column with unique values) for this table.
Each row of this table contains information about the salary of an employee.
Write a solution to find the second highest distinct salary from the Employee table. If there is no second highest salary, return null (return None in Pandas).

The result format is in the following example.', 'MEDIUM', 'https://leetcode.com/problems/second-highest-salary/description/', 'Input: 
Employee table:
+----+--------+
| id | salary |
+----+--------+
| 1  | 100    |
| 2  | 200    |
| 3  | 300    |
+----+--------+', 'Output: 
+---------------------+
| SecondHighestSalary |
+---------------------+
| 200                 |
+---------------------+', '# Write your MySQL query statement below
#sort the table in descending order
select
(select distinct Salary 
from Employee order by salary desc 
limit 1 offset 1) 
as SecondHighestSalary;  #offset means its skip first elemt and return the 2nd element', 'APPROVED', 'Second Highest Salary', '2026-07-22 16:40:11.467027', 1, 2, 16) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (12, '1 <= nums.length <= 1000
1 <= nums[i] <= 10^9
1 <= d <= 10^9', '2026-07-20 23:56:04.288144', 'You are given a 0-indexed integer array nums and an integer d. Your task is to count the number of triplets (i, j, k) such that i < j < k and the sum of the three selected elements is divisible by d. In other words, the triplet is considered valid if (nums[i] + nums[j] + nums[k]) % d == 0. The goal is to return the total number of such valid triplets', 'MEDIUM', 'https://algo.monster/liteproblems/2964', 'nums = [3, 3, 4, 7, 8]
d = 5', '3', 'import java.util.*;

class Solution {
    public int divisibleTripletCount(int[] nums, int d) {
        int n = nums.length;
        int count = 0;

        // Stores frequency of remainders for elements before j
        Map<Integer, Integer> map = new HashMap<>();

        for (int j = 0; j < n; j++) {

            // Check all k > j
            for (int k = j + 1; k < n; k++) {

                // Required remainder from nums[i]
                int required = (d - (nums[j] + nums[k]) % d) % d;

                // Add all previous elements having this remainder
                count += map.getOrDefault(required, 0);
            }

            // Store current element remainder for future iterations
            int remainder = nums[j] % d;
            map.put(remainder, map.getOrDefault(remainder, 0) + 1);
        }

        return count;
    }
}
Explanation
(0,1,2) â†’ 3 + 3 + 4 = 10 â†’ 10 % 5 = 0 

(0,2,4) â†’ 3 + 4 + 8 = 15 â†’ 15 % 5 = 0 

(1,2,4) â†’ 3 + 4 + 8 = 15 â†’ 15 % 5 = 0 ', 'APPROVED', 'Number of Divisible Triplet Sums', '2026-07-20 23:56:52.143268', 1, 2, 7) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (14, NULL, '2026-07-22 12:13:03.597836', 'A company wants to divide its employees into teams based on their salaries.

Each team must contain at least two employees.
All employees in a team must have the same salary.
Employees with the same salary must belong to the same team.
Employees with a unique salary are not assigned to any team.
Teams are assigned a team_id based on the ascending order of their salary. The team with the lowest eligible salary has team_id = 1. Employees who are not assigned to any team are not considered when assigning team IDs.

Write an SQL query to return the team_id of each employee who belongs to a team.

Return the result table ordered by team_id in ascending order. If multiple employees have the same team_id, order them by employee_id in ascending order.', 'MEDIUM', 'https://www.onlinegdb.com/', 'Employees table:
+-------------+---------+--------+
| employee_id | name    | salary |
+-------------+---------+--------+
| 2           | Meir    | 3000   |
| 3           | Michael | 3000   |
| 7           | Addilyn | 7400   |
| 8           | Juan    | 6100   |
| 9           | Kannon  | 7400   |
+-------------+---------+--------+', 'Result table:
+-------------+---------+--------+---------+
| employee_id | name    | salary | team_id |
+-------------+---------+--------+---------+
| 2           | Meir    | 3000   | 1       |
| 3           | Michael | 3000   | 1       |
| 7           | Addilyn | 7400   | 2       |
| 9           | Kannon  | 7400   | 2       |
+-------------+---------+--------+---------+', 'select employee_id, name, salary, dense_rank() over (order by salary asc) as team_id
    from Employees as e1
    where exists (
        select * from Employees as e2
            where e1.employee_id != e2.employee_id
            and e1.salary = e2.salary
    )
    order by team_id, employee_id;', 'APPROVED', 'Group Employees of the Same Salary', '2026-07-22 12:41:21.420577', 1, 2, 16) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (16, '1 <= nums.length <= 2 * 104
-1000 <= nums[i] <= 1000
-107 <= k <= 107', '2026-07-22 12:40:32.074471', 'Given an array of integers nums and an integer k, return the total number of subarrays whose sum equals to k.

A subarray is a contiguous non-empty sequence of elements within an array.', 'MEDIUM', 'https://leetcode.com/problems/subarray-sum-equals-k/description/', 'Input: nums = [1,1,1], k = 2', 'Output: 2', 'class Solution {
    public int subarraySum(int[] nums, int k) {
        HashMap<Integer,Integer> map = new HashMap<>();
        map.put(0,1);
        int sum=0;
        int count=0;
        for(int i=0;i<nums.length;i++){
            sum+=nums[i];
            if(map.containsKey(sum-k)){
                count+=map.get(sum-k);
            }
            if(map.containsKey(sum)){
                map.put(sum,map.get(sum)+1);
            }
            else{
                map.put(sum,1);
            }
        } 
        return count;
    }
}
Step 1: Create a HashMap to store the frequency of each prefix sum encountered while traversing the array.

Step 2: Insert (0, 1) into the map to handle the case where a subarray starting from index 0 has a sum equal to k.

Step 3: Initialize three variables:

sum to store the current prefix sum.
count to store the total number of valid subarrays.
The HashMap to track prefix sum frequencies.

Step 4: Traverse the array and add the current element to the running prefix sum.

Step 5: Check whether (sum - k) exists in the map. If it does, it means there is a previous prefix sum that forms a subarray with sum equal to k.

Step 6: Add the frequency of (sum - k) to count, since multiple occurrences of the same prefix sum can create multiple valid subarrays.

Step 7: Update the frequency of the current prefix sum in the map. If it already exists, increment its count; otherwise, insert it with a frequency of 1.

Step 8: Continue the above process until all elements have been processed.

Step 9: Return count, which represents the total number of subarrays whose sum is equal to k.', 'APPROVED', 'Subarray Sum Equals K', '2026-07-22 12:41:24.52426', 1, 2, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (15, '1 <= n <= 19', '2026-07-22 12:17:07.102779', 'Given an integer n, return the number of structurally unique BST''s (binary search trees) which has exactly n nodes of unique values from 1 to n.', 'MEDIUM', 'https://leetcode.com/problems/unique-binary-search-trees/description/', 'Input: n = 3', 'Output: 5', 'class Solution {
    public int numTrees(int n) {
        int dp[] = new int[n+1];
        dp[0]=1;
        dp[1]=1;
        for(int i=2;i<=n;i++){
            for(int j=0;j<i;j++){
                dp[i]+=dp[j]*dp[i-j-1];
            }
        }
        return dp[n];
    }
}

///Explanation 
// n=0 --> null node then Number of BST=>1
// n=1 --> [1] node then Number of BST=>1
// n=2 -->[1,2] nodes then Number of BST=> 2
// n=3 -->[1,2,3] nodes then number of BST=>5 
// n=4 --> [1,2,3,4] nodes then number of BST=>14
// thise Looks Like Catalan''s Number 
// where 
// C0=1,
// C1=1,
// C2=C0*C1+C1*C0=1+1=2,
// C3=C0*C2+C1*C1+C2*C0=2+1+2=5,
// THE FORMULA WILL BE
//     --> Cn+=C0*Cn-i-1   
', 'APPROVED', 'Unique Binary Search Trees', '2026-07-22 12:41:25.307815', 1, 2, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (13, '1 <= descriptions.length <= 104
descriptions[i].length == 3
1 <= parenti, childi <= 105
0 <= isLefti <= 1
The binary tree described by descriptions is valid.', '2026-07-22 12:01:45.51241', 'You are given a 2D integer array descriptions where descriptions[i] = [parenti, childi, isLefti] indicates that parenti is the parent of childi in a binary tree of unique values. Furthermore,

If isLefti == 1, then childi is the left child of parenti.
If isLefti == 0, then childi is the right child of parenti.
Construct the binary tree described by descriptions and return its root.

The test cases will be generated such that the binary tree is valid.', 'MEDIUM', 'https://leetcode.com/problems/create-binary-tree-from-descriptions/description/', 'Input: descriptions = [[20,15,1],[20,17,0],[50,20,1],[50,80,0],[80,19,1]]', 'Output: [50,20,80,15,17,19]
Explanation: The root node is the node with value 50 since it has no parent.
The resulting binary tree is shown in the diagram.', 'class Solution {

    public TreeNode createBinaryTree(int[][] descriptions) {

        Map<Integer, TreeNode> map = new HashMap<>();
        int childSum = 0;

        for(int[] query:descriptions)
        {
            int parent = query[0];
            int child = query[1];
            int isLeft = query[2];

            childSum += child;

            if(!map.containsKey(parent))
                map.put(parent, new TreeNode(parent));
            
            if(!map.containsKey(child))
                map.put(child, new TreeNode(child));
            
            if(isLeft==1)
                map.get(parent).left = map.get(child);
            else
                map.get(parent).right = map.get(child);
        }
        
        for(int i:map.keySet())
        {
            childSum -= i;
        }
        
        return map.get(childSum * -1);
    }
}
Approach

Step 1: Create a HashMap to store each node using its value as the key.

Step 2: Initialize childSum to store the sum of all child node values.

Step 3: Traverse each description and extract the parent, child, and isLeft values.

Step 4: Add every child node value to childSum.

Step 5: Create TreeNode objects for the parent and child if they are not already present in the map.

Step 6: Connect the child node to the parent as either the left or right child based on the isLeft flag.

Step 7: After constructing the tree, iterate through all node values in the map and subtract them from childSum.

Step 8: The remaining value in childSum will be the negative of the root node''s value because the root never appears as a child.

Step 9: Multiply childSum by -1 to get the root value and return the corresponding node from the map.', 'APPROVED', 'Create Binary Tree From Descriptions', '2026-07-22 12:41:19.895698', 1, 2, 18) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (18, '1 <= nums.length <= 104
-231 <= nums[i] <= 231 - 1', '2026-07-22 14:34:55.711892', 'Given an integer array nums, move all 0''s to the end of it while maintaining the relative order of the non-zero elements.

Note that you must do this in-place without making a copy of the array.', 'EASY', 'https://leetcode.com/problems/move-zeroes/description/', 'Input: nums = [0,1,0,3,12]', 'Output: [1,3,12,0,0]', 'class Solution {
    public void moveZeroes(int[] nums) {
        int idx=0;
        for(int i=0;i<nums.length;i++){
            if(nums[i]!=0){
                nums[idx++]=nums[i];
            }
        }
        for(int i=idx;i<nums.length;i++){
            nums[i]=0;
        }
    }
}
Approach

Step 1: Initialize an index variable idx to 0. It represents the position where the next non-zero element should be placed.

Step 2: Traverse the array from left to right.

Step 3: For each element, check whether it is non-zero.

Step 4: If the current element is non-zero, place it at index idx and increment idx.

Step 5: Continue this process until all non-zero elements have been moved to the beginning of the array while maintaining their relative order.

Step 6: After all non-zero elements have been placed, fill the remaining positions from idx to the end of the array with 0.

Step 7: The array is now modified in-place with all non-zero elements at the front and all zeroes moved to the end.', 'APPROVED', 'Move Zeroes', '2026-07-22 15:02:51.765993', 1, 2, 12) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (19, NULL, '2026-07-22 14:37:12.539422', 'Table: Logs

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| num         | varchar |
+-------------+---------+
In SQL, id is the primary key for this table.
id is an autoincrement column starting from 1.
 

Find all numbers that appear at least three times consecutively.

Return the result table in any order.

The result format is in the following example.', 'MEDIUM', 'https://leetcode.com/problems/consecutive-numbers/description/', 'Example 1:

Input: 
Logs table:
+----+-----+
| id | num |
+----+-----+
| 1  | 1   |
| 2  | 1   |
| 3  | 1   |
| 4  | 2   |
| 5  | 1   |
| 6  | 2   |
| 7  | 2   |
+----+-----+', 'Output: 
+-----------------+
| ConsecutiveNums |
+-----------------+
| 1               |
+-----------------+
Explanation: 1 is the only number that appears consecutively for at least three times.', '# Write your MySQL query statement below
Select DISTINCT l1.num as ConsecutiveNums from Logs l1
JOIN Logs l2 ON l1.id = l2.id - 1
JOIN Logs l3 ON l1.id = l3.id - 2
WHERE l1.num = l2.num AND l2.num = l3.num;', 'APPROVED', 'Consecutive Numbers', '2026-07-22 15:02:53.518082', 1, 2, 16) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (22, '1 <= capacity <= 3000
0 <= key <= 104
0 <= value <= 105', '2026-07-22 14:50:58.45031', 'Design a data structure that follows the constraints of a Least Recently Used (LRU) cache.

Implement the LRUCache class:

LRUCache(int capacity) Initialize the LRU cache with positive size capacity.
int get(int key) Return the value of the key if the key exists, otherwise return -1.
void put(int key, int value) Update the value of the key if the key exists. Otherwise, add the key-value pair to the cache. If the number of keys exceeds the capacity from this operation, evict the least recently used key.
The functions get and put must each run in O(1) average time complexity.', 'MEDIUM', 'https://leetcode.com/problems/lru-cache/description/', 'Input
["LRUCache", "put", "put", "get", "put", "get", "put", "get", "get", "get"]
[[2], [1, 1], [2, 2], [1], [3, 3], [2], [4, 4], [1], [3], [4]]', 'Output
[null, null, null, 1, null, -1, null, -1, 3, 4]', 'class Node {
    int key, value;
    Node prev, next;
    Node(int key, int value) {
        this.key = key;
        this.value = value;
    }
}

class LRUCache {
    private final int capacity;
    private final Map<Integer, Node> map;
    private final Node head, tail;

    public LRUCache(int capacity) {
        this.capacity = capacity;
        this.map = new HashMap<>();
        head = new Node(0, 0);
        tail = new Node(0, 0);
        head.next = tail;
        tail.prev = head;
    }
    
    public int get(int key) {
        if (!map.containsKey(key)) return -1;
        Node node = map.get(key);
        remove(node);
        insertAtFront(node);
        return node.value;
    }
    
    public void put(int key, int value) {
        if (map.containsKey(key)) {
            Node node = map.get(key);
            node.value = value;
            remove(node);
            insertAtFront(node);
        } else {
            if (map.size() == capacity) {
                Node lru = tail.prev;
                remove(lru);
                map.remove(lru.key);
            }
            Node newNode = new Node(key, value);
            insertAtFront(newNode);
            map.put(key, newNode);
        }
    }

    private void remove(Node node) {
        node.prev.next = node.next;
        node.next.prev = node.prev;
    }

    private void insertAtFront(Node node) {
        node.next = head.next;
        node.prev = head;
        head.next.prev = node;
        head.next = node;
    }
}
Approach

Step 1: Create a HashMap to store the mapping between keys and their corresponding nodes for O(1) access.

Step 2: Use a Doubly Linked List to maintain the order of recently used and least recently used nodes.

Step 3: Initialize two dummy nodes, head and tail, to simplify insertion and deletion operations.

Step 4: In the get() method, check whether the key exists in the HashMap. If it does not exist, return -1.

Step 5: If the key exists, remove the node from its current position and insert it at the front of the linked list to mark it as the most recently used, then return its value.

Step 6: In the put() method, check whether the key already exists.

Step 7: If the key exists, update its value, remove it from its current position, and move it to the front of the linked list.

Step 8: If the key does not exist and the cache is full, remove the least recently used node (the node just before the tail) from both the linked list and the HashMap.

Step 9: Create a new node, insert it at the front of the linked list, and add it to the HashMap.

Step 10: The remove() method deletes a node from the linked list by updating the previous and next pointers.

Step 11: The insertAtFront() method inserts a node immediately after the head, making it the most recently used node', 'APPROVED', 'LRU Cache', '2026-07-22 15:02:56.723818', 1, 2, 5) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (21, '1 <= heights.length <= 105
0 <= heights[i] <= 104', '2026-07-22 14:42:19.172179', 'Given an array of integers heights representing the histogram''s bar height where the width of each bar is 1, return the area of the largest rectangle in the histogram.', 'HARD', 'https://leetcode.com/problems/largest-rectangle-in-histogram/description/', 'heights = [2,1,5,6,2,3]', 'Output: 10
Explanation: The above is a histogram where width of each bar is 1.
The largest rectangle is shown in the red area, which has an area = 10 units.', '// Java
class Solution {
    public int largestRectangleArea(int[] heights) {
        int n = heights.length;
        int[] left = new int[n];
        int[] right = new int[n];
        Stack<Integer> stack = new Stack<>();

        // Nearest Smaller to Left
        for (int i = 0; i < n; i++) {
            while (!stack.isEmpty() && heights[stack.peek()] >= heights[i]) stack.pop();
            left[i] = stack.isEmpty() ? -1 : stack.peek();
            stack.push(i);
        }

        stack.clear(); // Reuse stack

        // Nearest Smaller to Right
        for (int i = n - 1; i >= 0; i--) {
            while (!stack.isEmpty() && heights[stack.peek()] >= heights[i]) stack.pop();
            right[i] = stack.isEmpty() ? n : stack.peek();
            stack.push(i);
        }

        int maxArea = 0;
        for (int i = 0; i < n; i++) {
            int width = right[i] - left[i] - 1;
            maxArea = Math.max(maxArea, heights[i] * width);
        }
        return maxArea;
    }
}

Approach

Step 1: Create two arrays, left and right, to store the indices of the nearest smaller element to the left and right of each bar.

Step 2: Create a stack to help find the nearest smaller elements efficiently.

Step 3: Traverse the histogram from left to right to find the nearest smaller element on the left for every bar. If no smaller element exists, store -1.

Step 4: Clear the stack so it can be reused for finding the nearest smaller elements on the right.

Step 5: Traverse the histogram from right to left to find the nearest smaller element on the right for every bar. If no smaller element exists, store n (the array length).

Step 6: For each bar, calculate its maximum possible width using the formula:
width = right[i] - left[i] - 1.

Step 7: Calculate the rectangle area for each bar using:
area = heights[i] * width.

Step 8: Update maxArea if the current rectangle area is larger than the previous maximum.

Step 9: After processing all bars, return maxArea as the largest rectangle area in the histogram.', 'APPROVED', 'Largest Rectangle in Histogram', '2026-07-22 15:02:57.830912', 1, 2, 13) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (17, '1 <= prices.length <= 105
0 <= prices[i] <= 104', '2026-07-22 14:27:11.225872', 'You are given an array prices where prices[i] is the price of a given stock on the ith day.

You want to maximize your profit by choosing a single day to buy one stock and choosing a different day in the future to sell that stock.

Return the maximum profit you can achieve from this transaction. If you cannot achieve any profit, return 0', 'EASY', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock/description/', 'Input: prices = [7,1,5,3,6,4]', 'Output: 5
Explanation: Buy on day 2 (price = 1) and sell on day 5 (price = 6), profit = 6-1 = 5.
Note that buying on day 2 and selling on day 1 is not allowed because you must buy before you sell', '
class Solution {
    public int maxProfit(int[] prices) {
        int buyPrice=Integer.MAX_VALUE;
        int maxProfit=0;
        for(int i=0;i<prices.length;i++){
            if(buyPrice<prices[i]){
                int profit=prices[i]-buyPrice;
                maxProfit=Math.max(profit,maxProfit);
            }
            else{
                buyPrice=prices[i];
            }
        }
        return maxProfit;
    }
}
Approach

Step 1: Initialize buyPrice with Integer.MAX_VALUE to keep track of the minimum stock price seen so far.

Step 2: Initialize maxProfit to 0 since no profit has been made initially.

Step 3: Traverse the prices array from left to right.

Step 4: For each day''s price, check if the current price is greater than the buyPrice.

Step 5: If the current price is greater, calculate the profit by subtracting buyPrice from the current price.

Step 6: Update maxProfit if the calculated profit is greater than the current maximum profit.

Step 7: If the current price is smaller than or equal to buyPrice, update buyPrice with the current price, as it offers a better buying opportunity.

Step 8: Continue this process until all prices have been processed.

Step 9: Return maxProfit, which represents the maximum profit that can be achieved from a single buy and sell transaction.', 'APPROVED', 'Best Time to Buy and Sell Stock', '2026-07-22 15:02:50.59909', 1, 2, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (24, '0 <= s.length <= 100
0 <= t.length <= 104
s and t consist only of lowercase English letters.', '2026-07-22 14:57:08.760813', 'Given two strings s and t, return true if s is a subsequence of t, or false otherwise.

A subsequence of a string is a new string that is formed from the original string by deleting some (can be none) of the characters without disturbing the relative positions of the remaining characters. (i.e., "ace" is a subsequence of "abcde" while "aec" is not).', 'EASY', 'https://leetcode.com/problems/is-subsequence/description/', 'Input: s = "abc", t = "ahbgdc"', 'Output: true', 'public class Solution {
    public boolean isSubsequence(String s, String t) {
        int i = 0, j = 0;
        while (i < s.length() && j < t.length()) {
            if (s.charAt(i) == t.charAt(j)) {
                i++;
            }
            j++;
        }
        return i == s.length();
    }


Approach

Step 1: Initialize two pointers, i and j, to 0. Pointer i traverses string s, and pointer j traverses string t.

Step 2: Traverse both strings while i is within s and j is within t.

Step 3: Compare the characters at s.charAt(i) and t.charAt(j).

Step 4: If both characters match, increment i to move to the next character in s.

Step 5: Always increment j to continue scanning through string t.

Step 6: Repeat the process until either all characters of s are matched or the end of t is reached.

Step 7: If i reaches s.length(), it means every character in s was found in the correct order within t, so return true. Otherwise, return false.', 'APPROVED', 'Is Subsequence', '2026-07-22 15:03:01.01209', 1, 2, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (25, '1 <= s.length <= 3 * 105
s consists of integers and operators (''+'', ''-'', ''*'', ''/'') separated by some number of spaces.
s represents a valid expression.
All the integers in the expression are non-negative integers in the range [0, 231 - 1].
The answer is guaranteed to fit in a 32-bit integer.', '2026-07-22 14:59:21.190472', 'Given a string s which represents an expression, evaluate this expression and return its value. 

The integer division should truncate toward zero.

You may assume that the given expression is always valid. All intermediate results will be in the range of [-231, 231 - 1].

Note: You are not allowed to use any built-in function which evaluates strings as mathematical expressions, such as eval().', 'MEDIUM', 'https://leetcode.com/problems/basic-calculator-ii/description/', 'Input: s = "3+2*2"', 'Output: 7', '//If this solution helped you consider giving it an upvote
class Solution {
    public int calculate(String s) {
        int res = 0, n = 0;
        Stack<Integer> st = new Stack<>();
        s += ''+'';
        char op = ''+'';
        for(int i = 0; i < s.length(); i++){
            char c = s.charAt(i);

            if(c == '' '') continue;

            if(Character.isDigit(c)){
                n = n * 10 + (c - ''0'');
                continue;
            }

            if(op == ''+'') st.push(n);
            else if(op == ''-'') st.push(-n);
            else if(op == ''*'') st.push(st.pop() * n);
            else if(op == ''/'') st.push(st.pop() / n);

            op = c;
            n = 0;
        }

        for(int i : st){
            res += i;
        }

        return res;
    }
}', 'APPROVED', 'Basic Calculator II', '2026-07-22 15:03:02.065731', 1, 2, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (26, 'n == gas.length == cost.length
1 <= n <= 105
0 <= gas[i], cost[i] <= 104
The input is generated such that the answer is unique.', '2026-07-22 15:01:20.145338', 'There are n gas stations along a circular route, where the amount of gas at the ith station is gas[i].

You have a car with an unlimited gas tank and it costs cost[i] of gas to travel from the ith station to its next (i + 1)th station. You begin the journey with an empty tank at one of the gas stations.

Given two integer arrays gas and cost, return the starting gas station''s index if you can travel around the circuit once in the clockwise direction, otherwise return -1. If there exists a solution, it is guaranteed to be unique.', 'MEDIUM', 'https://leetcode.com/problems/gas-station/description/', 'Input: gas = [1,2,3,4,5], cost = [3,4,5,1,2]', 'Output: 3
Explanation:
Start at station 3 (index 3) and fill up with 4 unit of gas. Your tank = 0 + 4 = 4
Travel to station 4. Your tank = 4 - 1 + 5 = 8
Travel to station 0. Your tank = 8 - 2 + 1 = 7
Travel to station 1. Your tank = 7 - 3 + 2 = 6
Travel to station 2. Your tank = 6 - 4 + 3 = 5
Travel to station 3. The cost is 5. Your gas is just enough to travel back to station 3.
Therefore, return 3 as the starting index.', 'class Solution {
    public int canCompleteCircuit(int[] gas, int[] cost) {
        int gasValue = 0;
        for(int i=0; i<gas.length; i++){
           gasValue += gas[i];
        }
        int costValue = 0;
        for(int j=0; j<cost.length; j++){
            costValue += cost[j];
        }
        if(gasValue < costValue){
            return -1;
        }
        int currGas = 0;
        int start = 0;
        for(int i=0; i<gas.length; i++){
            currGas = currGas + gas[i] - cost[i];

            if(currGas < 0){
                start = i+1;
                currGas = 0;
            }
        }
        return start;
    }
}

Approach

Step 1: Calculate the total amount of gas available by summing all elements in the gas array.

Step 2: Calculate the total cost required to travel between all stations by summing all elements in the cost array.

Step 3: If the total gas is less than the total cost, it is impossible to complete the circuit, so return -1.

Step 4: Initialize currGas to track the current remaining gas and start to store the potential starting station.

Step 5: Traverse all gas stations from left to right.

Step 6: At each station, update the current gas using:
currGas = currGas + gas[i] - cost[i].

Step 7: If currGas becomes negative, it means the current starting station cannot complete the journey up to this point.

Step 8: Update the starting station to i + 1 and reset currGas to 0.

Step 9: Continue the traversal until all stations have been processed.

Step 10: Return start, which represents the valid starting gas station index.', 'APPROVED', 'Gas Station', '2026-07-22 15:03:03.476962', 1, 2, 20) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (20, 'The number of nodes in both lists is in the range [0, 50].
-100 <= Node.val <= 100
Both list1 and list2 are sorted in non-decreasing order.', '2026-07-22 14:39:35.106543', 'You are given the heads of two sorted linked lists list1 and list2.

Merge the two lists into one sorted list. The list should be made by splicing together the nodes of the first two lists.

Return the head of the merged linked list.', 'EASY', 'https://leetcode.com/problems/merge-two-sorted-lists/description/', 'Input: list1 = [1,2,4], list2 = [1,3,4]
', 'Output: [1,1,2,3,4,4]
', 'class Solution {
    public ListNode mergeTwoLists(ListNode list1, ListNode list2) {
        ListNode mergel = new ListNode(-1);
        ListNode temp =mergel;
        while(list1!=null && list2!=null){
            if(list1.val<=list2.val){
                temp.next=list1;
                list1=list1.next;
                temp=temp.next;
            }
            else{
                temp.next=list2;
                list2=list2.next;
                temp=temp.next;
            }
        }
        while(list1!=null){
             temp.next=list1;
                list1=list1.next;
                temp=temp.next;
        }
        while(list2!=null){
             temp.next=list2;
                list2=list2.next;
                temp=temp.next;
        }
        return mergel.next;

    }
}
Approach

Step 1: Create a dummy node (mergel) to act as the starting point of the merged linked list.

Step 2: Create a pointer temp and initialize it to the dummy node. This pointer is used to build the merged list.

Step 3: Traverse both linked lists simultaneously until one of them becomes null.

Step 4: Compare the current values of list1 and list2.

Step 5: If list1.val is smaller than or equal to list2.val, attach the current node of list1 to the merged list and move list1 to its next node.

Step 6: Otherwise, attach the current node of list2 to the merged list and move list2 to its next node.

Step 7: Move the temp pointer to the last node of the merged list after every insertion.

Step 8: After the loop ends, if any nodes remain in list1, attach them directly to the merged list.

Step 9: Similarly, if any nodes remain in list2, attach them directly to the merged list.

Step 10: Return mergel.next, which points to the head of the merged sorted linked list.', 'APPROVED', 'Merge Two Sorted Lists', '2026-07-22 15:02:55.175367', 1, 2, 19) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (23, 'The number of nodes in the tree is in the range [1, 3 * 104].
-1000 <= Node.val <= 1000', '2026-07-22 14:54:05.759069', 'A path in a binary tree is a sequence of nodes where each pair of adjacent nodes in the sequence has an edge connecting them. A node can only appear in the sequence at most once. Note that the path does not need to pass through the root.

The path sum of a path is the sum of the node''s values in the path.

Given the root of a binary tree, return the maximum path sum of any non-empty path.', 'HARD', 'https://leetcode.com/problems/binary-tree-maximum-path-sum/description/', 'Input: root = [1,2,3]', 'Output: 6', 'class Solution {
    static int sum;
    public int maxPathSum(TreeNode root) {
        sum=Integer.MIN_VALUE;
      
        maxSumByDepth(root);
        return sum;
    }
    static int maxSumByDepth(TreeNode root){
        if(root==null){
            return 0;
        }
        int leftSum = Math.max(0,maxSumByDepth(root.left));
        int rightSum = Math.max(0,maxSumByDepth(root.right));
        sum=Math.max(leftSum+rightSum+root.val,sum);
        return Math.max(leftSum,rightSum)+root.val;


    }
}

Approach

Step 1: Initialize a global variable sum with Integer.MIN_VALUE to store the maximum path sum found so far.

Step 2: Call the recursive helper method maxSumByDepth() starting from the root node.

Step 3: If the current node is null, return 0 since it does not contribute to the path sum.

Step 4: Recursively calculate the maximum path sum from the left and right subtrees.

Step 5: Ignore negative path sums by taking Math.max(0, leftSum) and Math.max(0, rightSum), as they would reduce the overall path sum.

Step 6: Calculate the path sum passing through the current node using:
leftSum + rightSum + root.val.

Step 7: Update the global sum if the current path sum is greater than the maximum path sum found so far.

Step 8: Return the maximum path sum that can be extended to the parent node by choosing the larger of the left or right subtree and adding the current node''s value.

Step 9: After the recursion completes, return sum, which represents the maximum path sum in the binary tree.', 'APPROVED', 'Binary Tree Maximum Path Sum', '2026-07-22 15:02:59.626523', 1, 2, 10) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (27, '1 <= nums.length <= 105
-104 <= nums[i] <= 104', '2026-07-22 15:07:58.780336', 'Given an integer array nums, find the subarray with the largest sum, and return its sum.', 'MEDIUM', 'https://leetcode.com/problems/maximum-subarray/description/', 'Input: nums = [5,4,-1,7,8]', 'Output: 23
Explanation: The subarray [5,4,-1,7,8] has the largest sum 23.', 'class Solution {
    public int canCompleteCircuit(int[] gas, int[] cost) {
        int gasValue = 0;
        for(int i=0; i<gas.length; i++){
           gasValue += gas[i];
        }
        int costValue = 0;
        for(int j=0; j<cost.length; j++){
            costValue += cost[j];
        }
        if(gasValue < costValue){
            return -1;
        }
        int currGas = 0;
        int start = 0;
        for(int i=0; i<gas.length; i++){
            currGas = currGas + gas[i] - cost[i];

            if(currGas < 0){
                start = i+1;
                currGas = 0;
            }
        }
        return start;
    }
}

Approach

Step 1: Initialize sum to 0 to keep track of the current subarray sum.

Step 2: Initialize mx with Integer.MIN_VALUE to store the maximum subarray sum found so far.

Step 3: Traverse the array from left to right.

Step 4: Add the current element to the running sum using sum += nums[i].

Step 5: Compare the current sum with mx and update mx if the current sum is greater.

Step 6: If the current sum becomes negative, reset sum to 0 since a negative sum cannot contribute to a larger subarray sum.

Step 7: Continue this process until all elements have been processed.

Step 8: Return mx, which represents the maximum possible subarray sum.', 'APPROVED', 'Maximum Subarray', '2026-07-22 15:07:58.780336', 1, 1, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (29, 'n == height.length
1 <= n <= 2 * 104
0 <= height[i] <= 105', '2026-07-22 15:16:05.572197', 'Given n non-negative integers representing an elevation map where the width of each bar is 1, compute how much water it can trap after raining.', 'HARD', 'https://leetcode.com/problems/trapping-rain-water/description/', 'Input: height = [0,1,0,2,1,0,1,3,2,1,2,1]', 'Output: 6
Explanation: The above elevation map (black section) is represented by array [0,1,0,2,1,0,1,3,2,1,2,1]. In this case, 6 units of rain water (blue section) are being trapped', 'class Solution {
    public int trap(int[] height) {

        int n = height.length;
        int totalWater = 0;

        int leftMax = 0;
        int rightMax = 0;

        int start = 0;
        int end = n - 1;

        while (start < end) {

            leftMax = Math.max(leftMax, height[start]);
            rightMax = Math.max(rightMax, height[end]);

            if (leftMax < rightMax) {

                totalWater += leftMax - height[start];
                start++;

            } else {

                totalWater += rightMax - height[end];
                end--;
            }
        }

        return totalWater;
    }
}
Approach

Step 1: Initialize two pointers, start at the beginning of the array and end at the last index.

Step 2: Initialize leftMax and rightMax to store the maximum height encountered from the left and right sides, respectively.

Step 3: Initialize totalWater to 0 to store the total amount of trapped rainwater.

Step 4: Traverse the array while start is less than end.

Step 5: Update leftMax with the maximum of the current leftMax and height[start].

Step 6: Update rightMax with the maximum of the current rightMax and height[end].

Step 7: If leftMax is smaller than rightMax, calculate the water trapped at the start position using leftMax - height[start], add it to totalWater, and move the start pointer forward.

Step 8: Otherwise, calculate the water trapped at the end position using rightMax - height[end], add it to totalWater, and move the end pointer backward.

Step 9: Continue this process until both pointers meet.

Step 10: Return totalWater, which represents the total amount of trapped rainwater
', 'APPROVED', 'Trapping Rain Water', '2026-07-22 16:40:15.271051', 1, 2, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (31, '1 <= nums.length <= 100
0 <= nums[i] <= 1000', '2026-07-22 15:22:36.372656', 'You are a professional robber planning to rob houses along a street. Each house has a certain amount of money stashed. All houses at this place are arranged in a circle. That means the first house is the neighbor of the last one. Meanwhile, adjacent houses have a security system connected, and it will automatically contact the police if two adjacent houses were broken into on the same night.

Given an integer array nums representing the amount of money of each house, return the maximum amount of money you can rob tonight without alerting the police', 'MEDIUM', 'https://leetcode.com/problems/house-robber-ii/', 'Input: nums = [2,3,2]', 'Output: 3
Explanation: You cannot rob house 1 (money = 2) and then rob house 3 (money = 2), because they are adjacent houses.', 'class Solution {

    public int rob(int[] nums) {
        int n =nums.length;
        int [] dp1 = new int[nums.length];
        Arrays.fill(dp1,-1);
        int [] dp2 = new int[nums.length];
        Arrays.fill(dp2,-1);
        return Math.max(robber(dp1,n-1,2,nums)+nums[0],robber(dp2,n,1,nums));
    }

    static int robber(int [] dp,int n,int i,int [] nums){
            if(i>=n){
                return 0;
            }
            if(dp[i]!=-1){
                return dp[i];
            }
            int  chori =nums[i]+robber(dp,n,i+2,nums);
            int nachori = robber(dp,n,i+1,nums);
            dp[i]=Math.max(chori,nachori);
            return dp[i];
    }   



}

Approach

Step 1: Since the houses are arranged in a circle, the first and last houses cannot both be robbed.

Step 2: Consider two separate cases:

Rob the first house and exclude the last house.
Skip the first house and allow robbing the last house.

Step 3: Create two DP arrays (dp1 and dp2) and initialize them with -1 for memoization.

Step 4: For the first case, start from index 2 and calculate the maximum money that can be robbed until the second-last house, then add the value of the first house.

Step 5: For the second case, start from index 1 and calculate the maximum money that can be robbed until the last house.

Step 6: In the recursive robber() function, if the current index is beyond the allowed range, return 0.

Step 7: If the result for the current index is already computed, return it from the DP array.

Step 8: Calculate two choices:

Rob the current house and move to i + 2.
Skip the current house and move to i + 1.

Step 9: Store the maximum of the two choices in the DP array and return it.

Step 10: Return the maximum value obtained from the two cases, which represents the maximum amount that can be robbed without robbing adjacent houses in a circular arrangement.', 'APPROVED', 'House Robber II', '2026-07-22 16:40:18.081452', 1, 2, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (32, '1 â‰¤ start.size() = end.size() â‰¤ 105
0 â‰¤ start[i] < end[i] â‰¤ 106

', '2026-07-22 15:27:20.068643', 'Given two arrays start[] and end[] such that start[i] is the starting time of ith meeting and end[i] is the ending time of ith meeting. Return the minimum number of rooms required to attend all meetings.

Note: A person can also attend a meeting if it''s starting time is same as the previous meeting''s ending time.', 'HARD', 'https://www.geeksforgeeks.org/problems/attend-all-meetings-ii/1', 'Input: start[] = [1, 10, 7], end[] = [4, 15, 10]', 'Output: 1
Explanation: Since all the meetings are held at different times, it is possible to attend all the meetings in a single room.', 'public class Solution {
    public int minMeetingRooms(List<Interval> intervals) {
        intervals.sort((a, b) -> a.start - b.start);
        PriorityQueue<Integer> minHeap = new PriorityQueue<>();
        for (Interval interval : intervals) {
            if (!minHeap.isEmpty() && minHeap.peek() <= interval.start) {
                minHeap.poll();
            }
            minHeap.offer(interval.end);
        }
        return minHeap.size();
    }
}

Approach

Step 1: Sort all meeting intervals based on their start time.

Step 2: Create a Min Heap (Priority Queue) to store the end times of ongoing meetings.

Step 3: Traverse each meeting interval in sorted order.

Step 4: For the current meeting, check whether the earliest ending meeting has already finished by comparing the top of the min heap with the current meeting''s start time.

Step 5: If the earliest meeting has ended, remove its end time from the min heap since that meeting room can now be reused.

Step 6: Add the current meeting''s end time to the min heap, indicating that a meeting room is occupied until that time.

Step 7: Continue this process for all meeting intervals.

Step 8: After processing all meetings, the size of the min heap represents the minimum number of meeting rooms required.', 'APPROVED', 'Meeting Rooms II', '2026-07-22 16:40:20.339064', 1, 2, 21) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (33, '1 <= coins.length <= 12
1 <= coins[i] <= 231 - 1
0 <= amount <= 104
', '2026-07-22 15:30:43.076225', 'You are given an integer array coins representing coins of different denominations and an integer amount representing a total amount of money.

Return the fewest number of coins that you need to make up that amount. If that amount of money cannot be made up by any combination of the coins, return -1.

You may assume that you have an infinite number of each kind of coin.', 'MEDIUM', 'https://leetcode.com/problems/coin-change/description/', 'Input: coins = [1,2,5], amount = 11', 'Output: 3
Explanation: 11 = 5 + 5 + 1', 'class Solution {
    public int coinChange(int[] coins, int amount) {
        int [][] dp = new int[coins.length+1][amount+1];
        for(int i=0;i<=coins.length;i++){
            dp[i][0]=0;
        }
        for(int i=1;i<=amount;i++){
            dp[0][i]=amount+1;
        }

        for(int i=1;i<=coins.length;i++){
            for(int j=1;j<amount+1;j++){
                // lets include coin  
                if(coins[i-1]<=j){
                    dp[i][j]=Math.min(dp[i-1][j],dp[i][j-coins[i-1]]+1);
                }
                else{
                    // if coin is gretter then copy above coins numbers
                    dp[i][j]=dp[i-1][j];
                }
            }
        }
        return dp[coins.length][amount]>amount?-1:dp[coins.length][amount];

    }
}

Approach

Step 1: Create a 2D DP array dp, where dp[i][j] represents the minimum number of coins required to make the amount j using the first i coins.

Step 2: Initialize the first column (dp[i][0]) to 0 since zero coins are required to make an amount of 0.

Step 3: Initialize the first row (dp[0][j]) to amount + 1, representing an impossible state when no coins are available.

Step 4: Traverse each coin and each amount using nested loops.

Step 5: If the current coin value is less than or equal to the current amount, consider two choices:

Exclude the current coin and take the result from the previous row.
Include the current coin and add 1 to the result of the remaining amount.

Step 6: Store the minimum of these two choices in dp[i][j].

Step 7: If the current coin value is greater than the current amount, copy the value from the previous row since the coin cannot be used.

Step 8: Continue this process until all coins and amounts have been processed.

Step 9: If the final answer is greater than amount, return -1 because it is impossible to form the target amount; otherwise, return the minimum number of coins.', 'APPROVED', 'Coin Change', '2026-07-22 16:40:22.341189', 1, 2, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (35, 'm == obstacleGrid.length
n == obstacleGrid[i].length
1 <= m, n <= 100
obstacleGrid[i][j] is 0 or 1.', '2026-07-22 15:35:33.937592', 'You are given an m x n integer array grid. There is a robot initially located at the top-left corner (i.e., grid[0][0]). The robot tries to move to the bottom-right corner (i.e., grid[m - 1][n - 1]). The robot can only move either down or right at any point in time.

An obstacle and space are marked as 1 or 0 respectively in grid. A path that the robot takes cannot include any square that is an obstacle.

Return the number of possible unique paths that the robot can take to reach the bottom-right corner.

The testcases are generated so that the answer will be less than or equal to 2 * 109', 'MEDIUM', 'https://leetcode.com/problems/unique-paths-ii/description/', 'Input: obstacleGrid = [[0,0,0],[0,1,0],[0,0,0]]', 'Output: 2
Explanation: There is one obstacle in the middle of the 3x3 grid above.
There are two ways to reach the bottom-right corner:
1. Right -> Right -> Down -> Down
2. Down -> Down -> Right -> Right
', 'class Solution {
    public int uniquePathsWithObstacles(int[][] grid) {
        int n = grid.length;
        int m =grid[0].length;
        int [][]dp = new int[n][m];
        for(int i=0;i<n;i++){
            for(int j=0;j<m;j++){
                if(grid[i][j]==1){
                    dp[i][j]=0;
                }
                else if(i==0 && j==0){
                    dp[i][j]=1;
                }
                else{
                    int up=0;
                    int left=0;
                    if(i>0){
                         up=dp[i-1][j];
                    }
                    if(j>0){
                        left=dp[i][j-1];
                    }
                    dp[i][j]=up+left;
                }
            }
        }
        return dp[n-1][m-1];
    }
}

Approach

Step 1: Create a 2D DP array dp, where dp[i][j] represents the number of unique paths to reach cell (i, j).

Step 2: Traverse each cell of the grid using nested loops.

Step 3: If the current cell contains an obstacle (grid[i][j] == 1), set dp[i][j] to 0 since it cannot be reached.

Step 4: If the current cell is the starting cell (0, 0), initialize dp[0][0] to 1.

Step 5: For every other cell, calculate the number of paths coming from the top and the left.

Step 6: If the upper cell exists, take its value as the number of paths from above.

Step 7: If the left cell exists, take its value as the number of paths from the left.

Step 8: Store the sum of the top and left paths in dp[i][j].

Step 9: Continue this process until all cells have been processed.

Step 10: Return dp[n-1][m-1], which represents the total number of unique paths to reach the bottom-right cell.', 'APPROVED', 'Unique Paths II', '2026-07-22 16:40:24.69122', 1, 2, 11) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (36, '-231 <= x <= 231 - 1', '2026-07-22 16:18:19.266929', 'Given a signed 32-bit integer x, return x with its digits reversed. If reversing x causes the value to go outside the signed 32-bit integer range [-231, 231 - 1], then return 0.

Assume the environment does not allow you to store 64-bit integers (signed or unsigned).', 'MEDIUM', 'https://leetcode.com/problems/reverse-integer/description/', 'Input: x = 123', 'Output: 321', 'class Solution {
    public int reverse(int x) {
        int newnum=0;
        int sign = x<0?-1:1;
        int x1 = Math.abs(x);
        while(x1!=0){
            int rem=x1%10;
            if(newnum>(Integer.MAX_VALUE-rem)/10){
                return 0;
            }

            newnum=(newnum*10)+rem;
            x1/=10;
        }
        newnum=newnum*sign;
        return newnum;
    }
}
Approach

Step 1: Initialize newnum to 0 to store the reversed number.

Step 2: Determine the sign of the input number. Store -1 for negative numbers and 1 for positive numbers.

Step 3: Convert the number to its absolute value so that the digits can be processed uniformly.

Step 4: Traverse the digits of the number while it is not equal to 0.

Step 5: Extract the last digit using the modulus operator (% 10).

Step 6: Before adding the digit, check whether reversing the number would cause an integer overflow. If it does, return 0.

Step 7: Append the extracted digit to the reversed number using:
newnum = (newnum * 10) + rem.

Step 8: Remove the last digit from the original number by dividing it by 10.

Step 9: After processing all digits, multiply the reversed number by the original sign.

Step 10: Return the reversed integer.', 'APPROVED', 'Reverse Integer', '2026-07-22 16:40:26.020858', 1, 2, 6) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (40, 'm == board.length
n = board[i].length
1 <= m, n <= 6
1 <= word.length <= 15
board and word consists of only lowercase and uppercase English letters', '2026-07-22 16:29:24.793978', 'Given an m x n grid of characters board and a string word, return true if word exists in the grid.

The word can be constructed from letters of sequentially adjacent cells, where adjacent cells are horizontally or vertically neighboring. The same letter cell may not be used more than once.', 'HARD', 'https://leetcode.com/problems/word-search/description/', 'Input: board = [["A","B","C","E"],["S","F","C","S"],["A","D","E","E"]], word = "ABCCED"', 'Output: true', 'class Solution {
    public boolean exist(char[][] board, String word) {
        int rows = board.length;
        int cols = board[0].length;

        for (int i = 0; i < rows; i++) {
            for (int j = 0; j < cols; j++) {
                // start DFS if first letter matches
                if (board[i][j] == word.charAt(0) && dfs(board, word, i, j, 0))
                    return true;
            }
        }
        return false;
    }

    private boolean dfs(char[][] board, String word, int i, int j, int index) {
        // base case: word is fully matched
        if (index == word.length()) return true;

        // out of bounds or character mismatch
        if (i < 0 || j < 0 || i >= board.length || j >= board[0].length 
            || board[i][j] != word.charAt(index)) return false;

        char temp = board[i][j];
        board[i][j] = ''#''; // mark visited

        // try all 4 directions
        boolean found = dfs(board, word, i + 1, j, index + 1) ||
                        dfs(board, word, i - 1, j, index + 1) ||
                        dfs(board, word, i, j + 1, index + 1) ||
                        dfs(board, word, i, j - 1, index + 1);

        board[i][j] = temp; // backtrack

        return found;
    }
}', 'APPROVED', 'Word Search', '2026-07-22 16:40:29.441673', 1, 2, 10) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (42, '1 <= nums.length <= 3 * 104
-100 <= nums[i] <= 100
nums is sorted in non-decreasing order.', '2026-07-22 16:36:37.209189', 'Given an integer array nums sorted in non-decreasing order, remove the duplicates in-place such that each unique element appears only once. The relative order of the elements should be kept the same.

Consider the number of unique elements in nums to be kâ€‹â€‹â€‹â€‹â€‹â€‹â€‹â€‹â€‹â€‹â€‹â€‹â€‹â€‹. After removing duplicates, return the number of unique elements k.

The first k elements of nums should contain the unique numbers in sorted order. The remaining elements beyond index k - 1 can be ignored.', 'EASY', 'https://leetcode.com/problems/remove-duplicates-from-sorted-array/description/', 'Input: nums = [1,1,2]', 'Output: 2, nums = [1,2,_]', 'class Solution {
    public int removeDuplicates(int[] nums) {
        int count=1;
        for(int i=1;i<nums.length;i++){
            if(nums[i]!=nums[i-1]){
                nums[count++]=nums[i];
            }
            
        }
        return count;
    }
}

Approach

Step 1: Initialize a variable count to 1 since the first element of the sorted array is always unique.

Step 2: Traverse the array starting from index 1.

Step 3: Compare the current element with the previous element.

Step 4: If the current element is different, it is a unique element.

Step 5: Place the unique element at index count and increment count.

Step 6: If the current element is the same as the previous element, skip it since it is a duplicate.

Step 7: Continue this process until all elements have been processed.

Step 8: Return count, which represents the number of unique elements in the array', 'APPROVED', 'Remove Duplicates from Sorted Array', '2026-07-22 16:40:33.001307', 1, 2, 12) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (28, 'n == nums.length
1 <= n <= 300
nums[i] is either 0, 1, or 2.', '2026-07-22 15:11:22.446247', 'Given an array nums with n objects colored red, white, or blue, sort them in-place so that objects of the same color are adjacent, with the colors in the order red, white, and blue.

We will use the integers 0, 1, and 2 to represent the color red, white, and blue, respectively.

You must solve this problem without using the library''s sort function.', 'MEDIUM', 'https://leetcode.com/problems/maximum-subarray/description/', 'Input: nums = [2,0,2,1,1,0]', 'Output: [0,0,1,1,2,2]
', 'class Solution {
    public void sortColors(int[] nums) {
        int low = 0, mid = 0, high = nums.length - 1;

        while (mid <= high) {
            if (nums[mid] == 0) {
                swap(nums, low++, mid++);
            } else if (nums[mid] == 1) {
                mid++;
            } else { // nums[mid] == 2
                swap(nums, mid, high--);
            }
        }
    }

    private void swap(int[] nums, int i, int j) {
        int temp = nums[i];
        nums[i] = nums[j];
        nums[j] = temp;
    }
}

Approach

Step 1: Initialize three pointers: low, mid, and high. The low pointer tracks the position for 0s, mid is used to traverse the array, and high tracks the position for 2s.

Step 2: Traverse the array while mid is less than or equal to high.

Step 3: If nums[mid] is 0, swap it with the element at low, then increment both low and mid.

Step 4: If nums[mid] is 1, it is already in the correct position, so simply increment mid.

Step 5: If nums[mid] is 2, swap it with the element at high and decrement high. Do not increment mid because the swapped element needs to be checked.

Step 6: Continue this process until mid becomes greater than high.

Step 7: After the traversal, the array is sorted with all 0s first, followed by 1s, and then 2s.
', 'APPROVED', 'Sort Colors', '2026-07-22 16:40:13.591011', 1, 2, 9) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (30, '1 <= nums.length <= 100
0 <= nums[i] <= 400', '2026-07-22 15:19:19.147188', 'You are a professional robber planning to rob houses along a street. Each house has a certain amount of money stashed, the only constraint stopping you from robbing each of them is that adjacent houses have security systems connected and it will automatically contact the police if two adjacent houses were broken into on the same night.

Given an integer array nums representing the amount of money of each house, return the maximum amount of money you can rob tonight without alerting the police.', 'MEDIUM', 'https://leetcode.com/problems/house-robber/description/', 'Input: nums = [1,2,3,1]', 'Output: 4
Explanation: Rob house 1 (money = 1) and then rob house 3 (money = 3).
Total amount you can rob = 1 + 3 = 4.', 'class Solution {
    public int rob(int[] nums) {
        int [] dp = new int[nums.length+1];
        dp[0]=0;
        dp[1]=nums[0];
        for(int i=2;i<=nums.length;i++){
            dp[i]=Math.max(
                dp[i-1], /// thise previous house we skip thise
                dp[i-2]+nums[i-1] /// here add previou previouse recently robbed  and current house money we will calculate get max
          );
        }
    return dp[nums.length];
    }
}

Approach

Step 1: Create a dp array where dp[i] represents the maximum amount of money that can be robbed from the first i houses.

Step 2: Initialize dp[0] to 0 since robbing zero houses gives no money.

Step 3: Initialize dp[1] with nums[0] because when there is only one house, the maximum money is the value of that house.

Step 4: Traverse the houses from index 2 to nums.length.

Step 5: For each house, calculate two possible choices:

Skip the current house and keep the previous maximum profit (dp[i-1]).
Rob the current house and add its money to the maximum profit obtained up to two houses before (dp[i-2] + nums[i-1]).

Step 6: Store the maximum of these two choices in dp[i].

Step 7: Continue this process until all houses have been processed.

Step 8: Return dp[nums.length], which represents the maximum amount of money that can be robbed without robbing two adjacent houses.', 'APPROVED', 'House Robber', '2026-07-22 16:40:16.732149', 1, 2, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (34, '1 <= prices.length <= 3 * 104
0 <= prices[i] <= 104', '2026-07-22 15:33:14.620774', 'You are given an integer array prices where prices[i] is the price of a given stock on the ith day.

On each day, you may decide to buy and/or sell the stock. You can only hold at most one share of the stock at any time. However, you can sell and buy the stock multiple times on the same day, ensuring you never hold more than one share of the stock.

Find and return the maximum profit you can achieve.', 'MEDIUM', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-ii/description/', 'Input: prices = [7,1,5,3,6,4]', 'Output: 7
Explanation: Buy on day 2 (price = 1) and sell on day 3 (price = 5), profit = 5-1 = 4.
Then buy on day 4 (price = 3) and sell on day 5 (price = 6), profit = 6-3 = 3.
Total profit is 4 + 3 = 7.', 'class Solution {
    public int maxProfit(int[] prices) {
        int profit=0;
        for(int i=1;i<prices.length;i++){
            if(prices[i]>prices[i-1]){
                profit+=prices[i]-prices[i-1];
            }
        }
        return profit;
    }
}
Approach

Step 1: Initialize a variable profit to 0 to store the total profit.

Step 2: Traverse the prices array starting from index 1.

Step 3: Compare the current day''s price with the previous day''s price.

Step 4: If the current price is greater than the previous price, calculate the profit by subtracting the previous price from the current price.

Step 5: Add the calculated profit to the total profit.

Step 6: If the current price is less than or equal to the previous price, skip that day since no profit can be made.

Step 7: Continue this process until all prices have been processed.

Step 8: Return profit, which represents the maximum profit that can be earned by making multiple buy and sell transactions.', 'APPROVED', 'Best Time to Buy and Sell Stock II', '2026-07-22 16:40:23.466573', 1, 2, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (37, '0 <= n <= 5 * 106', '2026-07-22 16:20:53.579824', 'Given an integer n, return the number of prime numbers that are strictly less than n.', 'MEDIUM', 'https://leetcode.com/problems/count-primes/description/', 'Input: n = 10', 'Output: 4
Explanation: There are 4 prime numbers less than 10, they are 2, 3, 5, 7.', 'class Solution {
    public int countPrimes(int n) {
        if (n <= 2) return 0;

        boolean[] isPrime = new boolean[n];
        Arrays.fill(isPrime, true); // assume all numbers < n are prime
        isPrime[0] = isPrime[1] = false;

        for (int i = 2; i * i < n; i++) {
            if (isPrime[i]) {
                for (int j = i * i; j < n; j += i) {
                    isPrime[j] = false; // mark all multiples of i as not prime
                }
            }
        }

        int count = 0;
        for (boolean prime : isPrime) {
            if (prime) count++;
        }

        return count;
    }
}

Approach

Step 1: If n is less than or equal to 2, return 0 since there are no prime numbers less than 2.

Step 2: Create a boolean array isPrime of size n and initialize all values to true, assuming every number is prime initially.

Step 3: Mark 0 and 1 as false since they are not prime numbers.

Step 4: Traverse the numbers from 2 to âˆšn.

Step 5: If the current number is still marked as prime, mark all of its multiples as false because they are not prime.

Step 6: Start marking multiples from i * i, as smaller multiples have already been processed by previous prime numbers.

Step 7: Continue this process until all prime numbers up to âˆšn have been processed.

Step 8: Traverse the isPrime array and count all elements that are still marked as true.

Step 9: Return the total count of prime numbers less than n.', 'APPROVED', 'Count Primes', '2026-07-22 16:40:27.14238', 1, 2, 6) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (39, '1 <= nums.length <= 100
1 <= nums[i] <= 100', '2026-07-22 16:26:54.973849', 'You are given an array nums consisting of positive integers.

Return the total frequencies of elements in nums such that those elements all have the maximum frequency.

The frequency of an element is the number of occurrences of that element in the array.', 'EASY', 'https://leetcode.com/problems/count-elements-with-maximum-frequency/description/', 'Input: nums = [1,2,2,3,1,4]', 'Output: 4
Explanation: The elements 1 and 2 have a frequency of 2 which is the maximum frequency in the array.
So the number of elements in the array with maximum frequency is 4.', 'class Solution {
    public int maxFrequencyElements(int[] nums) {
        int [] freq = new int[101];
        for(int e:nums){
            freq[e]++;
        }
        int maxF=0;
        for(int i=0;i<freq.length;i++){
            maxF=Math.max(maxF,freq[i]);
        }
        int sum = 0;
        for(int i=0;i<freq.length;i++){
            if(freq[i]==maxF){
                sum+=freq[i];
            }
        }
        return sum;
    }
}

Approach

Step 1: Create a frequency array freq to store the occurrence count of each element.

Step 2: Traverse the input array and increment the frequency of each element in the freq array.

Step 3: Initialize maxF to 0 to store the maximum frequency found.

Step 4: Traverse the frequency array and update maxF with the highest frequency value.

Step 5: Initialize sum to 0 to store the total occurrences of elements having the maximum frequency.

Step 6: Traverse the frequency array again.

Step 7: If the frequency of the current element is equal to maxF, add its frequency to sum.

Step 8: Continue this process until all frequencies have been checked.

Step 9: Return sum, which represents the total number of occurrences of all elements having the maximum frequency.', 'APPROVED', 'Count Elements With Maximum Frequency', '2026-07-22 16:40:28.339251', 1, 2, 7) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (43, 'The number of nodes in each linked list is in the range [1, 100].
0 <= Node.val <= 9
It is guaranteed that the list represents a number that does not have leading zeros.', '2026-07-22 16:50:48.815', 'You are given two non-empty linked lists representing two non-negative integers. The digits are stored in reverse order, and each of their nodes contains a single digit. Add the two numbers and return the sum as a linked list.

You may assume the two numbers do not contain any leading zero, except the number 0 itself.', 'MEDIUM', 'https://leetcode.com/problems/add-two-numbers/description/', 'Input: l1 = [2,4,3], l2 = [5,6,4]', 'Output: [7,0,8]', 'class Solution {
    public ListNode addTwoNumbers(ListNode l1, ListNode l2) {
     ListNode dummy  = new ListNode(-1);
     ListNode temp = dummy;
     int total = 0;  // store the total sum value 
     int carry = 0;  // to store carry like if we exceed than 9 
     while(l1!=null || l2!=null||carry!=0){
        total=carry;   /// add carry 
        if(l1!=null){   // add l1 node value first and move next to l1 pointer
            total+=l1.val;
            l1=l1.next;
        }
        if(l2!=null){    /// add l2 node value and move l2 pointer to next node
            total+=l2.val;
            l2=l2.next;
        }

        int num = total%10;   // get the digit from thise like total=7  =>7%10==>7 remainder
        carry = total/10;     // get carry by dividing the total value 7/10==>0 if 11/10=1
        temp.next = new ListNode(num);   // then create new node with value of num   then move next 
        temp=temp.next;
     }
     return dummy.next;  // return the LinkedList by dummy=-1 and dummy.next=7
    }
}', 'REJECTED', 'Add Two Numbers', '2026-07-22 16:52:03.091981', 1, 6, 21) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (2, '2 <= nums.length <= 10^4', '2026-07-15 12:06:58.583715', 'Given an array of integers nums and an integer target, return indices of the two numbers such that they add up to the target.', 'EASY', 'https://leetcode.com/problems/two-sum/', 'Input : nums = [2,7,11,15], target = 9', 'Output: [0,1]', 'class Solution {
    public int[] twoSum(int[] nums, int target) {
        Map<Integer, Integer> numMap = new HashMap<>();
        int n = nums.length;

        
        for (int i = 0; i < n; i++) {
            numMap.put(nums[i], i);
        }

        
        for (int i = 0; i < n; i++) {
            int complement = target - nums[i];
            if (numMap.containsKey(complement) && numMap.get(complement) != i) {
                return new int[]{i, numMap.get(complement)};
            }
        }

        return new int[]{}; 
    }
}

Approach

Step 1: Create a HashMap to store each number as the key and its index as the value.

Step 2: Traverse the array and insert every element along with its index into the HashMap.

Step 3: Traverse the array again to find the required pair.

Step 4: For each element, calculate its complement using:
complement = target - nums[i].

Step 5: Check whether the complement exists in the HashMap.

Step 6: Ensure that the complement is not the same element by verifying that its index is different from the current index.

Step 7: If a valid complement is found, return the indices of the current element and its complement.

Step 8: If no valid pair exists after traversing the entire array, return an empty array.', 'APPROVED', 'Two Sum', '2026-07-22 17:05:14.858803', NULL, 1, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (44, '1 <= n <= 104', '2026-07-22 17:09:27.147714', 'Given an integer n, return a string array answer (1-indexed) where:

answer[i] == "FizzBuzz" if i is divisible by 3 and 5.
answer[i] == "Fizz" if i is divisible by 3.
answer[i] == "Buzz" if i is divisible by 5.
answer[i] == i (as a string) if none of the above conditions are true.', 'EASY', 'https://leetcode.com/problems/fizz-buzz/description/', 'Input: n = 15', 'Output: ["1","2","Fizz","4","Buzz","Fizz","7","8","Fizz","Buzz","11","Fizz","13","14","FizzBuzz"]', 'class Solution {
    public List<String> fizzBuzz(int n) {
        List<String> ans = new ArrayList<>();
        for(int i=1;i<=n;i++){
            if(i%3==0 && i%5==0){
                ans.add("FizzBuzz");
            }
            else if(i%3==0){
                ans.add("Fizz");
            }
            else if(i%5==0){
                ans.add("Buzz");
            }
            else{
                ans.add(Integer.toString(i));
            }
        }
        return ans;
    }
}

Approach

Step 1: Create a list ans to store the final output strings.

Step 2: Traverse the numbers from 1 to n.

Step 3: For each number, check if it is divisible by both 3 and 5. If yes, add "FizzBuzz" to the list.

Step 4: If the number is divisible only by 3, add "Fizz" to the list.

Step 5: If the number is divisible only by 5, add "Buzz" to the list.

Step 6: If the number is divisible by neither 3 nor 5, convert the number to a string and add it to the list.

Step 7: Continue this process until all numbers from 1 to n have been processed.

Step 8: Return the list containing the required Fizz Buzz sequence.', 'APPROVED', 'Fizz Buzz', '2026-07-22 17:09:27.147714', 1, 1, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (47, 'The number of nodes in the tree is in the range [1, 1000].
Node.val == 0', '2026-07-22 17:22:13.217957', 'You are given the root of a binary tree. We install cameras on the tree nodes where each camera at a node can monitor its parent, itself, and its immediate children.

Return the minimum number of cameras needed to monitor all nodes of the tree.', 'HARD', 'https://leetcode.com/problems/binary-tree-cameras/description/', 'Input: root = [0,0,null,0,0]', 'Output: 1
Explanation: One camera is enough to monitor all nodes if placed as shown.', 'class Solution {
    private int numOfCameras = 0;
    
    public int minCameraCover(TreeNode root) {
        return dfs(root) == -1 ? numOfCameras + 1 : numOfCameras;
    }
    
    // -1: NOT MONITORED
    //  0: MONITORED
    //  1: HAS CAMERA
    private int dfs(TreeNode root) {
        if (root == null) return 0;
        
        int left = dfs(root.left);
        int right = dfs(root.right);
        
        if (left == -1 || right == -1) {
            numOfCameras++;
            return 1; 
        }
        
        if (left == 1 || right == 1)
            return 0; 
        
        return -1;
    }
}
Approach

Step 1: Initialize a variable numOfCameras to keep track of the total number of cameras installed.

Step 2: Perform a post-order DFS traversal so that the left and right child nodes are processed before the current node.

Step 3: If the current node is null, return 0, indicating that it is already monitored.

Step 4: Recursively determine the state of the left and right child nodes.

Step 5: If either the left or right child is not monitored (-1), install a camera at the current node, increment numOfCameras, and return 1 to indicate that the current node has a camera.

Step 6: If either the left or right child already has a camera (1), return 0 to indicate that the current node is monitored.

Step 7: If both child nodes are monitored but neither has a camera, return -1 to indicate that the current node is not monitored.

Step 8: After the DFS traversal, check whether the root is still not monitored. If so, install one final camera at the root.

Step 9: Return the total number of cameras required to monitor all nodes in the binary tree.', 'APPROVED', 'Binary Tree Cameras', '2026-07-22 18:34:10.379112', 1, 6, 20) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (48, 'nums1.length == m
nums2.length == n
0 <= m <= 1000
0 <= n <= 1000
1 <= m + n <= 2000
-106 <= nums1[i], nums2[i] <= 10^6', '2026-07-22 17:26:24.126509', 'Given two sorted arrays nums1 and nums2 of size m and n respectively, return the median of the two sorted arrays.

The overall run time complexity should be O(log (m+n)).', 'HARD', 'https://leetcode.com/problems/median-of-two-sorted-arrays/description/', 'Input: nums1 = [1,3], nums2 = [2]', 'Output: 2.00000
Explanation: merged array = [1,2,3] and median is 2.', 'class Solution {
    public double findMedianSortedArrays(int[] nums1, int[] nums2) {
        int m = nums1.length;
        int n = nums2.length;
        int[] merge = new int[m + n];
        int i=0;
        int j=0;
        int k=0;
        while( i < nums1.length && j < nums2.length){
            if(nums1[i] < nums2[j]){
                merge[k] = nums1[i];
                i++;
            }
            else{
                merge[k] = nums2[j];
                j++;
            }
            k++;
        }
        while(i < nums1.length){
            merge[k] = nums1[i];
            i++;
            k++;
        }
        while(j < nums2.length){
            merge[k] = nums2[j];
            j++;
            k++;
        }
        double median = 0.0;
        int len = merge.length;
        int mid = len/2;
        if(len % 2 == 1){
            median = merge[mid];
        }
        else{
            median = (merge[mid-1] + merge[mid]) / 2.0;
        }
        return median;
        
    }
}

Approach

Step 1: Create a new array merge to store the merged elements of both sorted arrays.

Step 2: Initialize three pointers:

i for traversing nums1.
j for traversing nums2.
k for inserting elements into the merged array.

Step 3: Traverse both arrays simultaneously and compare the current elements.

Step 4: Insert the smaller element into the merged array and move the corresponding pointer forward.

Step 5: Continue this process until one of the arrays is completely traversed.

Step 6: Copy the remaining elements of nums1 (if any) into the merged array.

Step 7: Copy the remaining elements of nums2 (if any) into the merged array.

Step 8: Calculate the middle index of the merged array.

Step 9: If the merged array has an odd number of elements, the median is the middle element. Otherwise, the median is the average of the two middle elements.

Step 10: Return the calculated median.', 'APPROVED', 'Median of Two Sorted Arrays', '2026-07-22 18:34:11.533588', 1, 6, 4) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (49, 'm == grid.length
n == grid[i].length
1 <= m, n <= 200
0 <= grid[i][j] <= 200', '2026-07-22 17:29:04.714518', 'Given a m x n grid filled with non-negative numbers, find a path from top left to bottom right, which minimizes the sum of all numbers along its path.

Note: You can only move either down or right at any point in time.', 'MEDIUM', 'https://leetcode.com/problems/minimum-path-sum/description/', 'Input: grid = [[1,3,1],[1,5,1],[4,2,1]', 'Output: 7
Explanation: Because the path 1 â†’ 3 â†’ 1 â†’ 1 â†’ 1 minimizes the sum.', 'class Solution {
    public int minPathSum(int[][] grid) {
        
        int n = grid.length;
        int m = grid[0].length;

        int[][] dp = new int[n][m];
        dp[0][0] = grid[0][0];
        

        for(int i=0;i<n;i++){
            int d1 = Integer.MAX_VALUE,d2 = Integer.MAX_VALUE;
            for(int j=0;j<m;j++){
                if(i==0 && j==0) continue;
                if(i-1 >= 0)
                    d2 = dp[i-1][j];
                if(j-1 >= 0)
                    d1 = dp[i][j-1];

                dp[i][j] = grid[i][j] + Math.min(d1,d2);       
            }
        }

        return dp[n-1][m-1];

    }
}

Approach

Step 1: Create a 2D DP array dp, where dp[i][j] represents the minimum path sum required to reach cell (i, j).

Step 2: Initialize dp[0][0] with grid[0][0] since the starting cell is the beginning of the path.

Step 3: Traverse each cell of the grid using nested loops.

Step 4: Skip the starting cell because it is already initialized.

Step 5: For each cell, calculate the minimum path sum coming from the top cell, if it exists.

Step 6: Calculate the minimum path sum coming from the left cell, if it exists.

Step 7: Take the smaller of the two path sums and add the current cell''s value.

Step 8: Store the computed value in dp[i][j].

Step 9: Continue this process until all cells have been processed.

Step 10: Return dp[n-1][m-1], which represents the minimum path sum from the top-left corner to the bottom-right corner.', 'APPROVED', 'Minimum Path Sum', '2026-07-22 18:34:12.463437', 1, 6, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (57, '1 <= s.length <= 105
s[i] is either ''0'' or ''1''.', '2026-07-22 18:40:42.104726', 'Given a binary string s, return the number of non-empty substrings that have the same number of 0''s and 1''s, and all the 0''s and all the 1''s in these substrings are grouped consecutively.

Substrings that occur multiple times are counted the number of times they occur.', 'EASY', 'https://leetcode.com/problems/count-binary-substrings/description/', 'Input: s = "00110011"', 'Output: 6
Explanation: There are 6 substrings that have equal number of consecutive 1''s and 0''s: "0011", "01", "1100", "10", "0011", and "01".
Notice that some of these substrings repeat and are counted the number of times they occur.
Also, "00110011" is not a valid substring because all the 0''s (and 1''s) are not grouped together.', 'class Solution {
    public int countBinarySubstrings(String s) {
        List<Integer> groups = new ArrayList<>();
        int count = 1;
        for(int i = 1; i < s.length();i++){
            if(s.charAt(i) == s.charAt(i - 1)){
                count++;
            }
            else{
                groups.add(count);
                count = 1;
            }
        }
        groups.add(count);

        int result = 0;
        for(int i = 1; i < groups.size(); i++){
            result += Math.min(groups.get(i),groups.get(i - 1));
        }
        return result;
    }
}

Approach

Step 1: Create a list groups to store the lengths of consecutive groups of identical characters.

Step 2: Initialize count to 1 since the first character forms the first group.

Step 3: Traverse the string from the second character.

Step 4: If the current character is the same as the previous character, increment count.

Step 5: If the current character is different, add the current group length to groups and reset count to 1.

Step 6: After the traversal, add the last group length to the groups list.

Step 7: Traverse the groups list starting from the second group.

Step 8: For each pair of adjacent groups, add the minimum of their lengths to the result, since that many valid binary substrings can be formed.

Step 9: Continue this process until all adjacent groups have been processed.

Step 10: Return the total number of valid binary substrings.', 'APPROVED', 'Count Binary Substrings', '2026-07-22 19:03:19.971655', 1, 6, 12) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (65, 'The number of nodes in the list is n.
1 <= k <= n <= 5000
0 <= Node.val <= 1000', '2026-07-22 19:09:58.088563', 'Given the head of a linked list, reverse the nodes of the list k at a time, and return the modified list.

k is a positive integer and is less than or equal to the length of the linked list. If the number of nodes is not a multiple of k then left-out nodes, in the end, should remain as it is.

You may not alter the values in the list''s nodes, only nodes themselves may be changed', 'HARD', 'https://leetcode.com/problems/reverse-nodes-in-k-group/description/', 'Input: head = [1,2,3,4,5], k = 2', 'Output: [2,1,4,3,5]', 'class Solution {
    public ListNode reverseKGroup(ListNode head, int k) {
        ListNode t = head;
        ListNode curr = head;
        ListNode prev = null;
        int cnt = 0;

        while (t != null && cnt < k) {
            t = t.next;
            cnt++;
        }

        if (cnt < k) {
            return head;
        }

        for (int i = k; i > 0; i--) {
            t = curr.next;
            curr.next = prev;
            prev = curr;
            curr = t;
        }

        head.next = reverseKGroup(curr, k);

        return prev;
    }
}


Approach

Step 1: Initialize three pointers:

t to count the number of nodes.
curr to traverse the current group.
prev to build the reversed group.

Step 2: Traverse the list using t to check whether at least k nodes are available.

Step 3: If fewer than k nodes remain, return the current head without reversing.

Step 4: Reverse the next k nodes by changing the next pointers of each node.

Step 5: During reversal, store the next node before modifying the links.

Step 6: Move the prev and curr pointers forward after reversing each node.

Step 7: After reversing the current group, recursively call reverseKGroup() for the remaining linked list.

Step 8: Connect the last node of the reversed group (original head) to the head of the recursively reversed remaining list.

Step 9: Return prev, which becomes the new head of the current reversed group.', 'APPROVED', 'Reverse Nodes in K-Group', '2026-07-22 19:09:58.088563', 1, 1, 5) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (52, '1 <= nums.length <= 105
-104 <= nums[i] <= 104
k is in the range [1, the number of unique elements in the array].
It is guaranteed that the answer is unique', '2026-07-22 17:36:57.637993', 'Given an integer array nums and an integer k, return the k most frequent elements. You may return the answer in any order.', 'MEDIUM', 'https://leetcode.com/problems/top-k-frequent-elements/description/', 'Input: nums = [1,1,1,2,2,3], k = 2', 'Output: [1,2]', 'import java.util.*;

class Solution {
    public int[] topKFrequent(int[] nums, int k) {
        HashMap<Integer, Integer> map = new HashMap<>();
        
        // add the elements with there there freqqq
        for (int num : nums) {
           if(map.containsKey(num)){
            map.put(num,map.get(num)+1);
           }
           else{
            map.put(num,1);
           }
        }

        // Use a max heap (priority queue) to sort elements by frequency
        PriorityQueue<Integer> pq = new PriorityQueue<>((a, b) -> map.get(b) - map.get(a));
        pq.addAll(map.keySet());

        // Get the top k frequent elements
        int[] result = new int[k];
        for (int i = 0; i < k; i++) {
            result[i] = pq.remove();
        }

        return result;
    }
}

Approach

Step 1: Create a HashMap to store each element and its corresponding frequency.

Step 2: Traverse the input array and update the frequency of each element in the HashMap.

Step 3: Create a Max Heap (Priority Queue) that orders elements based on their frequencies in descending order.

Step 4: Insert all unique elements (keys of the HashMap) into the priority queue.

Step 5: Create an array result of size k to store the top k frequent elements.

Step 6: Remove the top element from the priority queue k times. Since the heap is ordered by frequency, each removed element has the highest remaining frequency.

Step 7: Store each removed element in the result array.

Step 8: Return the result array containing the top k most frequent elements.', 'APPROVED', 'Top K Frequent Elements', '2026-07-22 18:34:16.641393', 1, 6, 21) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (53, '0 <= n <= 30', '2026-07-22 17:41:22.941683', 'The Fibonacci numbers, commonly denoted F(n) form a sequence, called the Fibonacci sequence, such that each number is the sum of the two preceding ones, starting from 0 and 1. That is,

F(0) = 0, F(1) = 1
F(n) = F(n - 1) + F(n - 2), for n > 1.
Given n, calculate F(n)', 'EASY', 'https://leetcode.com/problems/fibonacci-number/description/', 'Input: n = 4', 'Output: 3
Explanation: F(4) = F(3) + F(2) = 2 + 1 = 3.', 'class Solution {
    public int fib(int n) {
        if(n<=1){
            return n;
        }
        return fib(n-1)+fib(n-2);
    }
}', 'APPROVED', 'Fibonacci Number', '2026-07-22 18:34:17.832814', 1, 6, 19) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (54, '1 <= s.length <= 105
s[i] is a printable ascii character.', '2026-07-22 17:43:37.777195', 'Write a function that reverses a string. The input string is given as an array of characters s.

You must do this by modifying the input array in-place with O(1) extra memory.', 'EASY', 'https://leetcode.com/problems/reverse-string/description/', 'Input: s = ["h","e","l","l","o"]', 'Output: ["o","l","l","e","h"]', 'class Solution {
    public void reverseString(char[] s) {
        int left=0;
        int right=s.length-1;
        while(left<right){
            char temp=s[left];
            s[left]=s[right];
            s[right]=temp;

            left++;
            right--;
        }
    }
}

Approach

Step 1: Initialize two pointers: left at the beginning of the array and right at the end of the array.

Step 2: Traverse the array while left is less than right.

Step 3: Swap the characters at the left and right pointers.

Step 4: Increment the left pointer to move towards the center.

Step 5: Decrement the right pointer to move towards the center.

Step 6: Continue this process until both pointers meet or cross each other.

Step 7: The character array is now reversed in-place.', 'APPROVED', 'Reverse String', '2026-07-22 18:34:19.065631', 1, 6, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (55, 'The number of nodes in the tree is in the range [0, 100].
-100 <= Node.val <= 100', '2026-07-22 18:26:53.114625', 'Given the root of a binary tree, return the inorder traversal of its nodes'' values', 'EASY', 'https://leetcode.com/problems/binary-tree-inorder-traversal/description/', 'Input: root = [1,null,2,3]

', 'Output: [1,3,2]', 'class Solution {

    public void Inorder(TreeNode root , ArrayList<Integer> list){
        if(root==null){
            return;
        }
        Inorder(root.left,list);
        list.add(root.val);
        Inorder(root.right,list);
    }
    public List<Integer> inorderTraversal(TreeNode root) {
        ArrayList<Integer> list = new ArrayList<>();
       Inorder(root,list);
       return list;
        
    }
}

Approach

Step 1: Create an empty ArrayList to store the inorder traversal of the binary tree.

Step 2: Call the recursive Inorder() function starting from the root node.

Step 3: If the current node is null, return since there are no more nodes to process.

Step 4: Recursively traverse the left subtree.

Step 5: Visit the current node and add its value to the list.

Step 6: Recursively traverse the right subtree.

Step 7: Repeat this process until all nodes in the binary tree have been visited.

Step 8: Return the list containing the inorder traversal of the binary tree.', 'APPROVED', 'Binary Tree Inorder Traversal', '2026-07-22 18:34:20.152745', 1, 6, 18) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (46, '1 <= routes.length <= 500.
1 <= routes[i].length <= 105
All the values of routes[i] are unique.
sum(routes[i].length) <= 10^5
0 <= routes[i][j] < 10^6
0 <= source, target < 10^6', '2026-07-22 17:19:10.74944', 'You are given an array routes representing bus routes where routes[i] is a bus route that the ith bus repeats forever.

For example, if routes[0] = [1, 5, 7], this means that the 0th bus travels in the sequence 1 -> 5 -> 7 -> 1 -> 5 -> 7 -> 1 -> ... forever.
You will start at the bus stop source (You are not on any bus initially), and you want to go to the bus stop target. You can travel between bus stops by buses only.

Return the least number of buses you must take to travel from source to target. Return -1 if it is not possible.', 'HARD', 'https://leetcode.com/problems/bus-routes/', 'Input: routes = [[1,2,7],[3,6,7]], source = 1, target = 6', 'Output: 2
Explanation: The best strategy is take the first bus to the bus stop 7, then take the second bus to the bus stop 6.', 'class Solution {
    public int numBusesToDestination(int[][] routes, int source, int target) {
        if (source == target) {
            return 0;
        }
        int maxStop = -1;
        for (int[] route : routes) {
            for (int stop : route) {
                maxStop = Math.max(maxStop, stop);
            }
        }
        if (maxStop < target) {
            return -1;
        }
        int n = routes.length;
        int[] minBusesToReach = new int[maxStop + 1];
        Arrays.fill(minBusesToReach, n + 1);
        minBusesToReach[source] = 0;
        boolean flag = true;
        while (flag) {
            flag = false;
            for (int[] route : routes) {
                int min = n + 1;
                for (int stop : route) {
                    min = Math.min(min, minBusesToReach[stop]);
                }
                min++;
                for (int stop : route) {
                    if (minBusesToReach[stop] > min) {
                        minBusesToReach[stop] = min;
                        flag = true;
                    }
                }
            }
            
        }
        return (minBusesToReach[target] < n + 1 ? minBusesToReach[target] : -1);
    }
}

Approach

Step 1: If the source and target are the same, return 0 since no bus is required.

Step 2: Find the maximum bus stop number from all routes to determine the size of the minBusesToReach array.

Step 3: If the maximum bus stop is smaller than the target, return -1 because the destination cannot be reached.

Step 4: Create an array minBusesToReach to store the minimum number of buses required to reach each bus stop, and initialize all values to a large number.

Step 5: Set the source stop''s value to 0 because no buses are needed to reach the starting point.

Step 6: Repeatedly traverse all bus routes until no further updates are possible.

Step 7: For each route, find the minimum number of buses required to reach any stop on that route.

Step 8: Add 1 to this minimum value, representing boarding one additional bus for that route.

Step 9: Update the minimum buses required for every stop on the current route if a smaller value is found.

Step 10: Continue this process until no bus stop values are updated, then return the minimum buses required to reach the target. If the target is still unreachable, return -1.', 'APPROVED', 'Bus Routes', '2026-07-22 18:34:09.045928', 1, 6, 15) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (50, '0 <= key, value <= 106
At most 104 calls will be made to put, get, and remove.', '2026-07-22 17:32:05.025081', 'Design a HashMap without using any built-in hash table libraries.

Implement the MyHashMap class:

MyHashMap() initializes the object with an empty map.
void put(int key, int value) inserts a (key, value) pair into the HashMap. If the key already exists in the map, update the corresponding value.
int get(int key) returns the value to which the specified key is mapped, or -1 if this map contains no mapping for the key.
void remove(key) removes the key and its corresponding value if the map contains the mapping for the key.', 'EASY', 'https://leetcode.com/problems/design-hashmap', 'Input
["MyHashMap", "put", "put", "get", "get", "put", "get", "remove", "get"]
[[], [1, 1], [2, 2], [1], [3], [2, 1], [2], [2], [2]]', 'Output
[null, null, null, 1, -1, null, 1, null, -1]', 'import java.util.HashMap;

class MyHashMap {
    static HashMap<Integer, Integer> map;

    public MyHashMap() {
        map = new HashMap<>();
    }

    public void put(int key, int value) {
        map.put(key, value); // Overwrite or insert as-is
    }

    public int get(int key) {
        return map.getOrDefault(key, -1); // Return -1 if not found
    }

    public void remove(int key) {
        map.remove(key);
    }
}

Approach

Step 1: Create a HashMap to store key-value pairs.

Step 2: Initialize the HashMap inside the constructor.

Step 3: In the put() method, insert the given key-value pair into the HashMap. If the key already exists, update its value.

Step 4: In the get() method, check whether the key exists in the HashMap.

Step 5: If the key exists, return its corresponding value; otherwise, return -1.

Step 6: In the remove() method, delete the specified key and its associated value from the HashMap.

Step 7: Repeat these operations whenever the corresponding methods are called.', 'APPROVED', 'Design HashMap', '2026-07-22 18:34:13.963253', 1, 6, 7) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (51, 'm == grid.length
n == grid[i].length
1 <= m, n <= 50
grid[i][j] is either 0 or 1.', '2026-07-22 17:34:33.149691', 'You are given an m x n binary matrix grid. An island is a group of 1''s (representing land) connected 4-directionally (horizontal or vertical.) You may assume all four edges of the grid are surrounded by water.

The area of an island is the number of cells with a value 1 in the island.

Return the maximum area of an island in grid. If there is no island, return 0.', 'EASY', 'https://leetcode.com/problems/max-area-of-island/description/', 'Input: grid = [[0,0,1,0,0,0,0,1,0,0,0,0,0],[0,0,0,0,0,0,0,1,1,1,0,0,0],[0,1,1,0,1,0,0,0,0,0,0,0,0],[0,1,0,0,1,1,0,0,1,0,1,0,0],[0,1,0,0,1,1,0,0,1,1,1,0,0],[0,0,0,0,0,0,0,0,0,0,1,0,0],[0,0,0,0,0,0,0,1,1,1,0,0,0],[0,0,0,0,0,0,0,1,1,0,0,0,0]]', 'Output: 6
Explanation: The answer is not 11, because the island must be connected 4-directionally.', 'class Solution {
    public int maxAreaOfIsland(int[][] grid) {
        int maxArea=0;
        int n = grid.length;
        int m = grid[0].length;

        for(int i=0;i<n;i++){
            for(int j=0;j<m;j++){
                if(grid[i][j]==1){
                    maxArea=Math.max(maxArea,dfs(grid,i,j)+1);
                }
            }
        }
        return maxArea;
    }

    static int dfs(int[][] grid,int i,int j){
        if(i<0||j<0||i>=grid.length||j>=grid[0].length){
            return 0;
        }
        if(grid[i][j]==0){
            return 0;
        }
        grid[i][j]=0;
        int Area=0;
        if(i+1<grid.length && grid[i+1][j]==1){
            Area+=dfs(grid,i+1,j)+1;
        }
        if(i-1>=0 && grid[i-1][j]==1){
            Area+=dfs(grid,i-1,j)+1;
        }
        if(j+1<grid[0].length && grid[i][j+1]==1){
            Area+=dfs(grid,i,j+1)+1;
        }
        if(j-1>=0 && grid[i][j-1]==1){
            Area+=dfs(grid,i,j-1)+1;
        }
        return Area;
    }
}

Approach

Step 1: Initialize maxArea to 0 to store the maximum island area found.

Step 2: Traverse every cell in the grid using nested loops.

Step 3: If the current cell contains land (1), start a DFS traversal from that cell.

Step 4: In the DFS function, first check whether the current cell is out of bounds or contains water (0). If so, return 0.

Step 5: Mark the current land cell as visited by changing its value from 1 to 0.

Step 6: Recursively explore all four directions (up, down, left, and right) to count all connected land cells.

Step 7: Add the area returned from each recursive call to calculate the total area of the current island.

Step 8: Compare the current island''s area with maxArea and update maxArea if the current island is larger.

Step 9: Continue this process until every cell in the grid has been processed.

Step 10: Return maxArea, which represents the area of the largest island in the grid.', 'APPROVED', 'Max Area of Island', '2026-07-22 18:34:15.221421', 1, 6, 15) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (56, '1 <= coins.length <= 300
1 <= coins[i] <= 5000
All the values of coins are unique.
0 <= amount <= 5000', '2026-07-22 18:30:15.670089', 'You are given an integer array coins representing coins of different denominations and an integer amount representing a total amount of money.

Return the number of combinations that make up that amount. If that amount of money cannot be made up by any combination of the coins, return 0.

You may assume that you have an infinite number of each kind of coin.

The final answer is guaranteed to fit into a signed 32-bit integer.', 'MEDIUM', 'https://leetcode.com/problems/coin-change-ii/description/', 'Input: amount = 5, coins = [1,2,5]', 'Output: 4
Explanation: there are four ways to make up the amount:
5=5
5=2+2+1
5=2+1+1+1
5=1+1+1+1+1', 'class Solution {
    public int change(int amount, int[] coins) {
        int n = coins.length+1;
        int dp[][] = new int[n][amount+1];
        for(int i=0;i<n;i++){
            dp[i][0]=1;  // for 0 we have exact 1 way

        }
        for(int i=1;i<amount+1;i++){
            dp[0][i]=0;
        }

        for(int i=1;i<n;i++){
            for(int j=1;j<=amount;j++){
                if(coins[i-1]<=j){
                     dp[i][j] = dp[i - 1][j] + dp[i][j - coins[i - 1]];
                }
                else{
                dp[i][j]=dp[i-1][j];
            }
            }
        }
        return dp[coins.length][amount];
    }
}

Step 1: Create a 2D DP array dp, where dp[i][j] represents the number of ways to make amount j using the first i coins.

Step 2: Initialize the first column (dp[i][0]) to 1 because there is exactly one way to make an amount of 0 (by choosing no coins).

Step 3: Initialize the first row (dp[0][j]) to 0 because it is impossible to make a positive amount without any coins.

Step 4: Traverse each coin and each amount using nested loops.

Step 5: If the current coin value is less than or equal to the current amount, consider two choices:

Exclude the current coin and take the number of ways from the previous row.
Include the current coin and add the number of ways to make the remaining amount using the same coin.

Step 6: Store the sum of these two choices in dp[i][j].

Step 7: If the current coin value is greater than the current amount, copy the value from the previous row since the coin cannot be used.

Step 8: Continue this process until all coins and amounts have been processed.

Step 9: Return dp[coins.length][amount], which represents the total number of distinct ways to make the given amount.





// | i\j       | 0 | 1 | 2 | 3 | 4 | 5 |
// | --------- | - | - | - | - | - | - |
// | 0 (âˆ…)     | 1 | 0 | 0 | 0 | 0 | 0 |
// | 1 (1)     | 1 | 1 | 1 | 1 | 1 | 1 |
// | 2 (1,2)   | 1 | 1 | 2 | 2 | 3 | 3 |
// | 3 (1,2,5) | 1 | 1 | 2 | 2 | 3 | 4 |

', 'APPROVED', 'Coin Change II', '2026-07-22 18:34:21.32936', 1, 6, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (58, '1 <= strs.length <= 200
0 <= strs[i].length <= 200
strs[i] consists of only lowercase English letters if it is non-empty.', '2026-07-22 18:46:09.132793', 'Write a function to find the longest common prefix string amongst an array of strings.

If there is no common prefix, return an empty string ""', 'EASY', 'https://leetcode.com/problems/longest-common-prefix/description/', 'Input: strs = ["flower","flow","flight"]', 'Output: "fl"', 'class Solution {
    public String longestCommonPrefix(String[] str) {
       String s = str[0];
       for(int i=1;i<str.length;i++){
        while(str[i].indexOf(s)!=0){
            s=s.substring(0,s.length()-1);
            if(s==""){
                return "";
            }
        }
       }
       return s;
    }
}

Approach

Step 1: Initialize the first string as the current longest common prefix.

Step 2: Traverse the remaining strings one by one.

Step 3: Check whether the current string starts with the current prefix.

Step 4: If it does not, repeatedly remove the last character from the prefix.

Step 5: Continue shortening the prefix until the current string starts with it or the prefix becomes empty.

Step 6: If the prefix becomes empty, return an empty string since there is no common prefix.

Step 7: Repeat the above process for all strings.

Step 8: Return the remaining prefix, which is the longest common prefix among all strings.', 'APPROVED', 'Longest Common Prefix', '2026-07-22 19:03:21.207497', 1, 6, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (59, '-2^31 <= x <= 2^31 - 1', '2026-07-22 18:48:16.844891', 'Given an integer x, return true if x is a palindrome, and false otherwise', 'EASY', 'https://leetcode.com/problems/palindrome-number/description/', 'Input: x = 121', 'Output: true
Explanation: 121 reads as 121 from left to right and from right to left.', 'class Solution {
    public boolean isPalindrome(int x) {
        if(x<0){
            return false;
        }
        int num=x;
        int newNum=0;
        while(num>0){
            int dig = num%10;
            newNum = (newNum*10)+dig;
            num/=10;
        }
        return x==newNum;
    }
}

Approach

Step 1: If the given number is negative, return false since negative numbers cannot be palindromes.

Step 2: Store the original number in a variable to compare it later.

Step 3: Initialize a variable newNum to 0 to store the reversed number.

Step 4: Traverse the digits of the number until it becomes 0.

Step 5: Extract the last digit using the modulus operator (% 10).

Step 6: Append the extracted digit to the reversed number.

Step 7: Remove the last digit from the original number by dividing it by 10.

Step 8: Continue this process until all digits have been processed.

Step 9: Compare the reversed number with the original number and return true if they are equal; otherwise, return false.', 'APPROVED', 'Palindrome Number', '2026-07-22 19:03:22.453743', 1, 6, 6) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (61, '1 <= nums.length <= 10
-10 <= nums[i] <= 10
All the numbers of nums are unique.', '2026-07-22 18:54:52.451275', 'Given an integer array nums of unique elements, return all possible subsets (the power set).

The solution set must not contain duplicate subsets. Return the solution in any order.', 'EASY', 'https://leetcode.com/problems/subsets/description/', 'Input: nums = [1,2,3]', 'Output: [[],[1],[2],[1,2],[3],[1,3],[2,3],[1,2,3]]', 'class Solution {
    public List<List<Integer>> subsets(int[] nums) {
        /// it store all subsets
        List<List<Integer>> ans = new ArrayList<>();
        // it store subset
        List<Integer> cur = new ArrayList<>();
        /// pass index , ans list , cur list , array
        geneSub(0 , ans , cur, nums);
        /// retruen the list which stored all the subsets
        return ans;
    }

    static void geneSub(int idx , List<List<Integer>> ans , List<Integer> cur,int[] arr){
        /// first add the null to List 
        ans.add(new ArrayList<>(cur));
        /// iterate loop how many elements shold add from idx
        for(int i=idx;i<arr.length;i++){
            cur.add(arr[i]);
            geneSub(i+1,ans,cur,arr);
            /// lastly after adding remove one by one at last and add others possibles
            cur.remove(cur.size()-1);
        }
    }
}', 'APPROVED', 'Subsets', '2026-07-22 19:03:25.882529', 1, 6, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (62, 'm == grid.length
n == grid[i].length
1 <= m, n <= 10
grid[i][j] is 0, 1, or 2.', '2026-07-22 18:56:38.52876', 'You are given an m x n grid where each cell can have one of three values:

0 representing an empty cell,
1 representing a fresh orange, or
2 representing a rotten orange.
Every minute, any fresh orange that is 4-directionally adjacent to a rotten orange becomes rotten.

Return the minimum number of minutes that must elapse until no cell has a fresh orange. If this is impossible, return -1.', 'HARD', 'https://leetcode.com/problems/rotting-oranges', 'Input: grid = [[2,1,1],[0,1,1],[1,0,1]]', 'Output: -1
Explanation: The orange in the bottom left corner (row 2, column 0) is never rotten, because rotting only happens 4-directionally.', 'class Solution {
static class Pair{
    int row;
    int col;
    int time;
    Pair(int row,int col,int time){
        this.row=row;
        this.col=col;
        this.time=time;
    }
}
    public int orangesRotting(int[][] grid) {
        int freshOrng=0;
        int n = grid.length;
        int m = grid[0].length;
        Queue<Pair> rp = new LinkedList<>();
        for(int i=0;i<n;i++){
            for(int j=0;j<m;j++){
                if(grid[i][j]==2){
                    rp.offer(new Pair(i,j,0));
                }
                if(grid[i][j]==1){
                    freshOrng++;
                }
            }
        }
        int maxTime=0;
        int []rowDiff = {0,-1,0,1};
        int[] colDiff = {-1,0,1,0};
        while(!rp.isEmpty()){
            Pair cur = rp.poll();
            for(int i=0;i<rowDiff.length;i++){
                int nR = cur.row+rowDiff[i];
                int nC = cur.col+colDiff[i];
                if((nR>=0 && nR<n) && (nC>=0 && nC<m) && grid[nR][nC]==1){
                    rp.offer(new Pair(nR,nC,cur.time+1));
                    grid[nR][nC]=2;
                    maxTime=cur.time+1;
                    freshOrng--;
                }
            }
        }
        if(freshOrng>0){
            return -1;
        }
        return maxTime;
    }
}', 'APPROVED', 'Rotting Oranges', '2026-07-22 19:03:27.337638', 1, 6, 15) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (63, 'The number of nodes in the tree is in the range [2, 105].
-109 <= Node.val <= 109
All Node.val are unique.
p != q
p and q will exist in the tree.', '2026-07-22 18:59:37.647781', 'Given a binary tree, find the lowest common ancestor (LCA) of two given nodes in the tree.

According to the definition of LCA on Wikipedia: â€œThe lowest common ancestor is defined between two nodes p and q as the lowest node in T that has both p and q as descendants (where we allow a node to be a descendant of itself).â€', 'MEDIUM', 'https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-tree/description/', 'Input: root = [3,5,1,6,2,0,8,null,null,7,4], p = 5, q = 1', 'Output: 3
Explanation: The LCA of nodes 5 and 1 is 3.', 'class Solution {

    static boolean getPath(TreeNode root, TreeNode n, ArrayList<TreeNode> path) {
        if (root == null) {
            return false;
        }

        path.add(root);

        if (root.val == n.val) {
            return true;
        }

        boolean leftSideSearch = getPath(root.left, n, path);
        boolean rightSideSearch = getPath(root.right, n, path);

        if (leftSideSearch || rightSideSearch) {
            return true;
        }

        path.remove(path.size() - 1);
        return false;
    }

    public TreeNode lowestCommonAncestor(TreeNode root, TreeNode p, TreeNode q) {
        ArrayList<TreeNode> path1 = new ArrayList<>();
        ArrayList<TreeNode> path2 = new ArrayList<>();

        getPath(root, p, path1);
        getPath(root, q, path2);

        int i = 0;
        for (; i < path1.size() && i < path2.size(); i++) {
            if (path1.get(i) != path2.get(i)) {
                break;
            }
        }

        return path1.get(i - 1);
    }
}

Approach

Step 1: Create two lists, path1 and path2, to store the path from the root to nodes p and q.

Step 2: Use the recursive getPath() function to find the path from the root to node p.

Step 3: Again, use the getPath() function to find the path from the root to node q.

Step 4: In the getPath() function, if the current node is null, return false.

Step 5: Add the current node to the path.

Step 6: If the current node matches the target node, return true.

Step 7: Recursively search for the target node in the left and right subtrees.

Step 8: If the target node is found in either subtree, return true; otherwise, remove the current node from the path (backtracking) and return false.

Step 9: After obtaining both paths, traverse them simultaneously and compare the nodes at each index.

Step 10: Stop when the nodes become different. The previous common node is the Lowest Common Ancestor.

Step 11: Return the last common node as the answer.', 'APPROVED', 'Lowest Common Ancestor of a Binary Tree', '2026-07-22 19:03:28.420536', 1, 6, 17) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (60, '1 <= s.length <= 30
s consists of lowercase English letters, digits, and square brackets ''[]''.
s is guaranteed to be a valid input.
All the integers in s are in the range [1, 300].', '2026-07-22 18:51:20.451614', 'Given an encoded string, return its decoded string.

The encoding rule is: k[encoded_string], where the encoded_string inside the square brackets is being repeated exactly k times. Note that k is guaranteed to be a positive integer.

You may assume that the input string is always valid; there are no extra white spaces, square brackets are well-formed, etc. Furthermore, you may assume that the original data does not contain any digits and that digits are only for those repeat numbers, k. For example, there will not be input like 3a or 2[4].

The test cases are generated so that the length of the output will never exceed 10^5.', 'MEDIUM', 'https://leetcode.com/problems/decode-string/description/', 'Input: s = "3[a]2[bc]"', 'Output: "aaabcbc"', 'class Solution {
    public String decodeString(String s) {
        Stack<Character> st = new Stack<>();
        for(int i=0;i<s.length();i++){
            if(s.charAt(i)!='']''){
                st.push(s.charAt(i));
            }
            else {
                StringBuilder storeTopchar = new StringBuilder();
                while(!st.isEmpty() && st.peek()!=''[''){
                    storeTopchar.insert(0,st.pop());
                }
                String toRepeat = storeTopchar.toString();
                st.pop();
                StringBuilder storeNum = new StringBuilder();
                while(!st.isEmpty() && st.peek()>=''0'' && st.peek()<=''9''){
                     storeNum.insert(0,st.pop());
                }
                int numTimes  = Integer.parseInt(storeNum.toString());
                while(numTimes-->0){
                    for(int j=0;j<toRepeat.length();j++){
                        st.push(toRepeat.charAt(j));
                    }
                }
            }    
        }
        StringBuilder res = new StringBuilder();
       while(!st.isEmpty()){
        res.insert(0,st.pop());
       }
        return res.toString();
    }
}

Approach

Step 1: Create a stack to store characters while traversing the string.

Step 2: Traverse each character of the input string.

Step 3: If the current character is not '']'', push it onto the stack.

Step 4: When '']'' is encountered, pop characters until ''['' is found to obtain the encoded substring.

Step 5: Remove the ''['' from the stack.

Step 6: Pop all digits before ''['' to determine the number of times the substring should be repeated.

Step 7: Convert the extracted digits into an integer.

Step 8: Push the decoded substring back onto the stack the required number of times.

Step 9: Continue this process until the entire input string has been processed.

Step 10: Pop all remaining characters from the stack, reverse their order, and return the final decoded string.', 'APPROVED', 'Decode String', '2026-07-22 19:03:24.057053', 1, 6, 19) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (64, 'm == heightMap.length
n == heightMap[i].length
1 <= m, n <= 200
0 <= heightMap[i][j] <= 2 * 104', '2026-07-22 19:02:01.360919', 'Given an m x n integer matrix heightMap representing the height of each unit cell in a 2D elevation map, return the volume of water it can trap after raining.', 'HARD', 'https://leetcode.com/problems/trapping-rain-water-ii/description/', 'Input: heightMap = [[1,4,3,1,3,2],[3,2,1,3,2,4],[2,3,3,2,3,1]]', 'Output: 4
Explanation: After the rain, water is trapped between the blocks.
We have two small ponds 1 and 3 units trapped.
The total volume of water trapped is 4.', 'class Solution {
    public int trapRainWater(int[][] heightMap) {
        int[][] directions = { { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 } };
        int rows = heightMap.length;
        int cols = heightMap[0].length;
        PriorityQueue<int[]> pq = new PriorityQueue<>((a, b) -> a[0] - b[0]);
        boolean[][] visited = new boolean[rows][cols];
        int cellsNotVisited = rows * cols;
        int waterLevel = 0;
        int ans = 0;
        // Adding corner values in pq 
        // on corners no water can be stored
        for (int i = 0; i < rows; i++) {
            pq.offer(new int[] { heightMap[i][0], i, 0 });
            pq.offer(new int[] { heightMap[i][cols - 1], i, cols - 1 });
            cellsNotVisited -= 2;
            visited[i][0] = true;
            visited[i][cols - 1] = true;
        }
        for (int i = 1; i < cols - 1; i++) {
            pq.offer(new int[] { heightMap[0][i], 0, i });
            pq.offer(new int[] { heightMap[rows - 1][i], rows - 1, i });
            cellsNotVisited -= 2;
            visited[0][i] = true;
            visited[rows - 1][i] = true;
        }

        while (!pq.isEmpty()) {
            int[] cur = pq.poll();
            int h = cur[0];
            int row = cur[1];
            int col = cur[2];
            waterLevel = Math.max(waterLevel, h);
            for (int[] dir : directions) {
                int r = row + dir[0];
                int c = col + dir[1];
                if (r < 0 || c < 0 || r >= rows || c >= cols || visited[r][c])
                    continue;
                ans += Math.max(0, waterLevel - heightMap[r][c]);
                pq.offer(new int[] {Math.max(waterLevel, heightMap[r][c]) , r ,c });
                cellsNotVisited--;
                visited[r][c] = true;
                if(cellsNotVisited == 0){
                    return ans;
                }               
            }
        }
        return ans;
    }
}

Step 1: Create a Min Heap (Priority Queue) to always process the cell with the minimum height first.

Step 2: Create a visited matrix to keep track of the cells that have already been processed.

Step 3: Add all boundary cells to the priority queue and mark them as visited since water cannot be trapped on the boundary.

Step 4: Initialize waterLevel to 0 and ans to 0 to store the total trapped water.

Step 5: While the priority queue is not empty, remove the cell with the smallest height.

Step 6: Update the current waterLevel as the maximum of the current water level and the height of the removed cell.

Step 7: Explore all four neighboring cells (up, down, left, and right).

Step 8: If a neighboring cell is within bounds and has not been visited, calculate the trapped water as waterLevel - neighborHeight if the result is positive.

Step 9: Add the neighboring cell to the priority queue with height max(waterLevel, neighborHeight) and mark it as visited.

Step 10: Continue this process until all cells have been processed, then return the total trapped water', 'APPROVED', 'Trapping Rain Water II', '2026-07-22 19:03:29.63118', 1, 6, 21) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (66, 'The number of nodes in the list is in the range [1, 100].
1 <= Node.val <= 100', '2026-07-23 13:55:35.123121', 'Given the head of a singly linked list, return the middle node of the linked list.

If there are two middle nodes, return the second middle node.', 'EASY', 'https://leetcode.com/problems/middle-of-the-linked-list/', 'Input: head = [1,2,3,4,5]', 'Output: [3,4,5]
Explanation: The middle node of the list is node 3.', 'class Solution {
    public ListNode middleNode(ListNode head) {
        if(head==null){
            return null;
        }
        ListNode slow = head;
        ListNode fast = head;
        while(fast!=null && fast.next!=null){
            slow=slow.next;
            fast=fast.next.next;
        }
        return slow;
    }
}

Approach

Step 1: Check if the linked list is empty. If it is, return null.

Step 2: Initialize two pointers, slow and fast, at the head of the linked list.

Step 3: Traverse the linked list while fast and fast.next are not null.

Step 4: Move the slow pointer one step forward.

Step 5: Move the fast pointer two steps forward.

Step 6: Continue this process until the fast pointer reaches the end of the linked list.

Step 7: Return the slow pointer, which points to the middle node of the linked list.', 'APPROVED', 'Middle of the Linked List', '2026-07-23 14:06:32.236888', 1, 6, 5) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (67, 'The number of nodes in both lists is in the range [0, 50].
-100 <= Node.val <= 100
Both list1 and list2 are sorted in non-decreasing order.', '2026-07-23 14:00:04.74471', 'You are given the heads of two sorted linked lists list1 and list2.

Merge the two lists into one sorted list. The list should be made by splicing together the nodes of the first two lists.

Return the head of the merged linked list.', 'EASY', 'https://leetcode.com/problems/merge-two-sorted-lists/description/', 'Input: list1 = [1,2,4], list2 = [1,3,4]', 'Output: [1,1,2,3,4,4]', 'class Solution {
    public ListNode mergeTwoLists(ListNode list1, ListNode list2) {
        ListNode mergel = new ListNode(-1);
        ListNode temp =mergel;
        while(list1!=null && list2!=null){
            if(list1.val<=list2.val){
                temp.next=list1;
                list1=list1.next;
                temp=temp.next;
            }
            else{
                temp.next=list2;
                list2=list2.next;
                temp=temp.next;
            }
        }
        while(list1!=null){
             temp.next=list1;
                list1=list1.next;
                temp=temp.next;
        }
        while(list2!=null){
             temp.next=list2;
                list2=list2.next;
                temp=temp.next;
        }
        return mergel.next;

    }
}

Approach

Step 1: Create a dummy node to simplify the merging process.

Step 2: Initialize a pointer temp to the dummy node. This pointer will build the merged linked list.

Step 3: Traverse both linked lists while neither list is empty.

Step 4: Compare the values of the current nodes in both lists.

Step 5: Attach the node with the smaller value to the merged list and move the corresponding list pointer forward.

Step 6: Move the temp pointer to the newly added node.

Step 7: If one linked list becomes empty, attach all remaining nodes of the other linked list to the merged list.

Step 8: Return dummy.next (mergel.next), which points to the head of the merged sorted linked list.', 'APPROVED', 'Merge Two Sorted Lists', '2026-07-23 14:06:33.571753', 1, 6, 5) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (68, '-2^31 <= val <= 2^31 - 1
Methods pop, top and getMin operations will always be called on non-empty stacks.
At most 3 * 104 calls will be made to push, pop, top, and getMin.', '2026-07-23 14:04:45.011447', 'Design a stack that supports push, pop, top, and retrieving the minimum element in constant time.

Implement the MinStack class:

MinStack() initializes the stack object.
void push(int value) pushes the element value onto the stack.
void pop() removes the element on the top of the stack.
int top() gets the top element of the stack.
int getMin() retrieves the minimum element in the stack.
You must implement a solution with O(1) time complexity for each function.', 'MEDIUM', 'https://leetcode.com/problems/min-stack/description/', 'Input
["MinStack","push","push","push","getMin","pop","top","getMin"]
[[],[-2],[0],[-3],[],[],[],[]]', 'Output
[null,null,null,null,-3,null,0,-2]

Explanation
MinStack minStack = new MinStack();
minStack.push(-2);
minStack.push(0);
minStack.push(-3);
minStack.getMin(); // return -3
minStack.pop();
minStack.top();    // return 0
minStack.getMin(); // return -2', 'class MinStack {
    int min = Integer.MAX_VALUE;
    Stack<Integer> stack = new Stack<>();

    public void push(int x) {
        if (x <= min) {
            stack.push(min);
            min = x;
        }
        stack.push(x);
    }

    public void pop() {
        if (stack.pop() == min) {
            min = stack.pop();
        }
    }

    public int top() {
        return stack.peek();
    }

    public int getMin() {
        return min;
    }
}
Approach

Step 1: Initialize a variable min with Integer.MAX_VALUE to keep track of the current minimum element.

Step 2: Create a stack to store the elements.

Step 3: In the push() method, check whether the new element is less than or equal to the current minimum.

Step 4: If it is a new minimum, first push the previous minimum onto the stack, then update min and push the new element.

Step 5: In the pop() method, remove the top element from the stack.

Step 6: If the removed element is equal to the current minimum, pop once more to restore the previous minimum value.

Step 7: In the top() method, return the top element of the stack.

Step 8: In the getMin() method, return the current minimum element stored in min.', 'APPROVED', 'Min Stack', '2026-07-23 14:06:34.65951', 1, 6, 13) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (69, '10 <= low <= high <= 10^9', '2026-07-23 16:13:23.627953', 'An integer has sequential digits if and only if each digit in the number is one more than the previous digit.

Return a sorted list of all the integers in the range [low, high] inclusive that have sequential digits.', 'MEDIUM', 'https://leetcode.com/problems/sequential-digits/description/', 'Input: low = 100, high = 300', 'Output: [123,234]', 'class Solution {
    static final int[] q = new int[45];

    static {
        int n = 0;

        for (int i = 1; i < 10; i++)
            q[n++] = i;

        for (int i = 0; i < n; i++) {
            int d = q[i] % 10;

            if (d < 9) 
                q[n++] = q[i] * 10 + d + 1;
        }
    }

    public List<Integer> sequentialDigits(int low, int high) {
        List<Integer> res = new ArrayList<>();

        for (int x : q)
            if (x >= low && x <= high)
                res.add(x);

        return res;
    }
}

Approach

Step 1: Create a static array q to store all possible sequential digit numbers.

Step 2: Insert all single-digit numbers (1 to 9) into the array.

Step 3: Traverse the generated numbers one by one.

Step 4: Extract the last digit of the current number.

Step 5: If the last digit is less than 9, generate a new sequential number by appending the next consecutive digit.

Step 6: Store the newly generated sequential number back into the array.

Step 7: Continue this process until all possible sequential digit numbers have been generated.

Step 8: Traverse the precomputed array.

Step 9: If a number lies within the range [low, high], add it to the result list.

Step 10: Return the list containing all sequential digit numbers in sorted order.', 'APPROVED', ' Sequential Digits', '2026-07-23 16:13:49.248946', 1, 2, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (70, '1 <= words.length <= 1000
1 <= words[i].length <= 30
words[i] consists of lowercase English letters.', '2026-07-24 16:25:18.432255', 'Given an array of strings words representing an English Dictionary, return the longest word in words that can be built one character at a time by other words in words.

If there is more than one possible answer, return the longest word with the smallest lexicographical order. If there is no answer, return the empty string.

Note that the word should be built from left to right with each additional character being added to the end of a previous word. ', 'MEDIUM', 'https://leetcode.com/problems/longest-word-in-dictionary/description/', 'Input: words = ["w","wo","wor","worl","world"]', 'Output: "world"
Explanation: The word "world" can be built one character at a time by "w", "wo", "wor", and "worl".', 'class Solution {
    static String ans;

    static class Node {
        Node[] children = new Node[26];
        boolean eow = false;

        Node() {
            for (int i = 0; i < 26; i++) {
                children[i] = null;
            }
        }
    }

    static Node root;

    static void insertTrie(String str) {
        Node cur = root;

        for (int i = 0; i < str.length(); i++) {
            int idx = str.charAt(i) - ''a'';

            if (cur.children[idx] == null) {
                cur.children[idx] = new Node();
            }

            cur = cur.children[idx];
        }

        cur.eow = true;
    }

    static void longest(Node root, StringBuilder temp) {
        if (root == null) {
            return;
        }

        for (int i = 0; i < 26; i++) {
            if (root.children[i] != null && root.children[i].eow) {
                char ch = (char) (i + ''a'');
                temp.append(ch);

                if (temp.length() > ans.length()) {
                    ans = temp.toString();
                }

                longest(root.children[i], temp);
                temp.deleteCharAt(temp.length() - 1);
            }
        }
    }

    public String longestWord(String[] words) {
        ans = "";
        root = new Node();

        for (String word : words) {
            insertTrie(word);
        }

        longest(root, new StringBuilder());

        return ans;
    }
}
Approach

Step 1: Create a Trie to store all the words in the dictionary.

Step 2: Insert every word into the Trie character by character and mark the last node as the end of a word.

Step 3: Initialize an empty string ans to store the longest valid word.

Step 4: Start a DFS traversal from the root of the Trie.

Step 5: Visit only those child nodes that are not null and are marked as the end of a word (eow == true).

Step 6: Add the current character to a temporary string while moving deeper into the Trie.

Step 7: If the temporary string becomes longer than the current answer, update ans.

Step 8: Recursively continue the DFS for the current child node.

Step 9: After returning from recursion, remove the last character from the temporary string (backtracking) to explore other possible words.

Step 10: After the DFS completes, return ans, which contains the longest word that can be built one character at a time.

', 'APPROVED', 'Longest Word in Dictionary', '2026-07-24 16:25:18.432255', 1, 1, 23) ON CONFLICT DO NOTHING;
INSERT INTO public.questions (question_id, constraints, created_at, description, difficulty, external_link, input_format, output_format, solution_text, status, title, updated_at, approved_by, submitted_by, topic_id) VALUES (71, 'm == board.length
n == board[i].length
1 <= m, n <= 12
board[i][j] is a lowercase English letter.
1 <= words.length <= 3 * 10^4
1 <= words[i].length <= 10
words[i] consists of lowercase English letters.
All the strings of words are unique.', '2026-07-24 16:28:18.781466', 'Given an m x n board of characters and a list of strings words, return all words on the board.

Each word must be constructed from letters of sequentially adjacent cells, where adjacent cells are horizontally or vertically neighboring. The same letter cell may not be used more than once in a word.', 'HARD', 'https://leetcode.com/problems/longest-word-in-dictionary/description/', 'Input: board = [["o","a","a","n"],["e","t","a","e"],["i","h","k","r"],["i","f","l","v"]], words = ["oath","pea","eat","rain"]', 'Output: ["eat","oath"]', 'class Solution {
     Set<String> result;
    char[][] brd;
    int m, n;
    Node root;
     private class Node {
        Node[] children = new Node[26];
        boolean isEndOfWord = false;
        int wordLen;
    }
    public List<String> findWords(char[][] board, String[] words) {
        root = new Node();
        m = board.length;
        n = board[0].length;
        brd = board;
        result = new HashSet<>();
        StringBuilder sb = new StringBuilder();
        for (String word : words) {
            buildTree(word);
        }
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                dfs(root, i, j, sb);
                // sb = new StringBuilder();
            }
        }
        return new ArrayList<>(result);
    }
    private void buildTree(String word) {
        root = buildTree(root, word, 0);
    }

    private Node buildTree(Node x, String word, int d) {
        if (x == null) x = new Node();
        if (d == word.length()) {
            x.isEndOfWord = true;
            x.wordLen = d;
            return x;
        }
        char c = word.charAt(d);
        x.children[c - ''a''] = buildTree(x.children[c - ''a''], word, d + 1);
        return x;
    }

    private void dfs(Node x, int row, int col, StringBuilder str) {
        if (0 <= row && row < m && 0 <= col && col < n) {
            char c = brd[row][col];
            if (c != ''#'' && x.children[c - ''a''] != null) {
                brd[row][col] = ''#'';
                str.append(c);
                if (x.children[c - ''a''].isEndOfWord &&  x.children[c - ''a''].wordLen == str.length()) {
                    result.add(str.toString());
                }
                dfs(x.children[c - ''a''], row - 1, col, str);
                dfs(x.children[c - ''a''], row, col - 1, str);
                dfs(x.children[c - ''a''], row, col + 1, str);
                dfs(x.children[c - ''a''], row + 1, col, str);
                brd[row][col] = c;
                str.deleteCharAt(str.length() - 1);
            }
        }
    }
}

Approach

Step 1: Create a Trie and insert all the given words into it.

Step 2: Each Trie node stores its child nodes, whether it represents the end of a word, and the length of the word.

Step 3: Traverse every cell of the board and start a DFS from each cell.

Step 4: During DFS, check whether the current board character exists as a child in the Trie.

Step 5: If no matching Trie node exists, stop exploring that path.

Step 6: Mark the current board cell as visited by replacing its character with ''#''.

Step 7: Add the current character to a temporary string.

Step 8: If the current Trie node represents the end of a word and the string length matches the stored word length, add the word to the result.

Step 9: Recursively explore all four directions (up, down, left, and right).

Step 10: After exploring all possible paths, restore the original character in the board and remove the last character from the temporary string (backtracking).

Step 11: Continue this process for every cell in the board.

Step 12: Return all the unique words found in the board.', 'APPROVED', 'Word Search II', '2026-07-24 16:28:18.781466', 1, 1, 23) ON CONFLICT DO NOTHING;


--
-- Data for Name: company_question; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (1, 1, 2) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (2, 1, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (3, 1, 4) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (5, 1, 6) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (6, 3, 7) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (7, 1, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (8, 3, 2) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (9, 3, 9) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (10, 3, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (11, 3, 4) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (12, 3, 6) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (13, 1, 7) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (14, 3, 8) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (15, 4, 10) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (16, 5, 4) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (18, 5, 12) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (19, 42, 13) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (20, 7, 14) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (21, 42, 15) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (22, 42, 16) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (23, 42, 2) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (24, 42, 17) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (25, 42, 18) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (26, 42, 19) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (27, 42, 20) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (28, 42, 21) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (29, 39, 22) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (30, 39, 23) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (31, 39, 24) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (32, 39, 25) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (33, 39, 26) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (34, 21, 27) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (35, 13, 28) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (36, 1, 29) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (37, 3, 30) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (38, 3, 31) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (39, 1, 32) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (40, 3, 33) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (41, 1, 34) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (42, 28, 35) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (43, 4, 36) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (44, 5, 37) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (45, 4, 38) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (46, 8, 39) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (47, 7, 40) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (48, 7, 41) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (49, 9, 42) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (50, 3, 43) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (51, 11, 2) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (52, 16, 44) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (54, 11, 46) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (55, 41, 47) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (56, 14, 48) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (57, 14, 49) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (58, 14, 50) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (59, 14, 51) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (60, 14, 52) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (61, 3, 53) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (62, 5, 54) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (63, 10, 55) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (64, 3, 56) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (65, 3, 57) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (66, 13, 58) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (67, 5, 59) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (68, 29, 60) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (69, 42, 61) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (70, 18, 62) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (71, 1, 63) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (72, 33, 64) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (73, 7, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (74, 3, 65) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (75, 3, 66) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (76, 3, 67) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (77, 3, 68) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (78, 8, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (79, 13, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (80, 14, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (82, 17, 4) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (83, 16, 4) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (84, 44, 3) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (85, 16, 6) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (86, 5, 9) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (87, 14, 9) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (88, 1, 9) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (89, 1, 41) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (90, 3, 38) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (91, 16, 10) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (92, 18, 15) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (93, 22, 15) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (94, 1, 13) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (95, 1, 19) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (96, 1, 22) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (97, 21, 22) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (98, 1, 21) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (99, 1, 17) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (100, 1, 24) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (101, 1, 25) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (102, 1, 26) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (103, 1, 20) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (104, 1, 23) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (105, 1, 27) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (106, 1, 31) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (107, 1, 33) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (108, 1, 35) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (109, 1, 36) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (110, 1, 40) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (111, 3, 14) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (112, 3, 20) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (113, 3, 42) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (114, 3, 39) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (115, 3, 61) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (116, 1, 67) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (117, 1, 66) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (118, 1, 64) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (119, 3, 60) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (120, 3, 22) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (121, 3, 48) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (122, 3, 58) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (123, 3, 27) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (124, 3, 55) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (125, 18, 69) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (126, 15, 46) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (127, 15, 70) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (128, 3, 70) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (129, 1, 70) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (130, 15, 71) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (131, 3, 71) ON CONFLICT DO NOTHING;
INSERT INTO public.company_question (company_question_id, company_id, question_id) VALUES (132, 1, 71) ON CONFLICT DO NOTHING;


--
-- Data for Name: user_progress; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.user_progress (progress_id, status, updated_at, question_id, user_id) VALUES (1, 'SOLVED', '2026-07-20 22:00:49.075398', 2, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.user_progress (progress_id, status, updated_at, question_id, user_id) VALUES (2, 'SOLVED', '2026-07-20 22:08:41.57978', 7, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.user_progress (progress_id, status, updated_at, question_id, user_id) VALUES (3, 'ATTEMPTED', '2026-07-20 22:17:51.983376', 7, 2) ON CONFLICT DO NOTHING;
INSERT INTO public.user_progress (progress_id, status, updated_at, question_id, user_id) VALUES (5, 'SOLVED', '2026-07-20 23:15:15.287508', 4, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.user_progress (progress_id, status, updated_at, question_id, user_id) VALUES (4, 'ATTEMPTED', '2026-07-20 23:39:35.790543', 3, 1) ON CONFLICT DO NOTHING;
INSERT INTO public.user_progress (progress_id, status, updated_at, question_id, user_id) VALUES (6, 'SOLVED', '2026-07-20 23:56:13.67379', 9, 2) ON CONFLICT DO NOTHING;
INSERT INTO public.user_progress (progress_id, status, updated_at, question_id, user_id) VALUES (7, 'BOOKMARKED', '2026-07-22 16:45:16.19082', 6, 6) ON CONFLICT DO NOTHING;
INSERT INTO public.user_progress (progress_id, status, updated_at, question_id, user_id) VALUES (8, 'SOLVED', '2026-07-24 16:10:54.411802', 33, 1) ON CONFLICT DO NOTHING;


--
-- Name: companies_company_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.companies_company_id_seq', 45, true);


--
-- Name: company_question_company_question_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.company_question_company_question_id_seq', 132, true);


--
-- Name: questions_question_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.questions_question_id_seq', 71, true);


--
-- Name: topics_topic_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.topics_topic_id_seq', 23, true);


--
-- Name: user_progress_progress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.user_progress_progress_id_seq', 8, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_user_id_seq', 7, true);


--
-- PostgreSQL database dump complete
--


