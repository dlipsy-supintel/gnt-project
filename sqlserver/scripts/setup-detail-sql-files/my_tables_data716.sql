INSERT INTO [role] ([ROLE], [ROLENAME], [DEFAULT], [INVERSION], [DIRECTION], [RCATTYP], [RFUNCTYP]) VALUES (N'C', N'conjunctive         ', N'conjunctiv', N'          ', N'up=dependency                 ', N'conjunctive', N'conjunctive');

INSERT INTO [role] ([ROLE], [ROLENAME], [DEFAULT], [INVERSION], [DIRECTION], [RCATTYP], [RFUNCTYP]) VALUES (N'O', N'organizer           ', N'default   ', N'          ', N'down=control                  ', N'organizer  ', N'organizer  ');

INSERT INTO [role] ([ROLE], [ROLENAME], [DEFAULT], [INVERSION], [DIRECTION], [RCATTYP], [RFUNCTYP]) VALUES (N'R', N'replacement         ', N'nondefault', N'inversion ', N'both dependency and control   ', N'standard   ', N'standard   ');

INSERT INTO [role] ([ROLE], [ROLENAME], [DEFAULT], [INVERSION], [DIRECTION], [RCATTYP], [RFUNCTYP]) VALUES (N'S', N'standard            ', N'default   ', N'          ', N'both dependency and control   ', N'standard   ', N'standard   ');

INSERT INTO [role] ([ROLE], [ROLENAME], [DEFAULT], [INVERSION], [DIRECTION], [RCATTYP], [RFUNCTYP]) VALUES (N'D', N'downstandardized    ', N'nondefault', N'inversion ', N'down=control                  ', N'organizer  ', N'standard   ');

INSERT INTO [role] ([ROLE], [ROLENAME], [DEFAULT], [INVERSION], [DIRECTION], [RCATTYP], [RFUNCTYP]) VALUES (N'Z', N'standardized        ', N'nondefault', N'          ', N'up=dependency                 ', N'organizer  ', N'standard   ');
