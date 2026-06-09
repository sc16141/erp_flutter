import 'dart:convert';

TeacherModels teacherProfileModelFromJson(String str) =>
    TeacherModels.fromJson(json.decode(str));

String teacherProfileModelToJson(TeacherModels data) =>
    json.encode(data.toJson());

class TeacherModels {
  TeacherModels({
    required this.data,
    required this.message,
    required this.status,
  });

  TeacherProfileData data;
  String message;
  String status;

  // DUMMY DATA FACTORY
  factory TeacherModels.createDummy() {
    return TeacherModels(
      data: TeacherProfileData(
        name: "NAVEEN NAVEEN",
        staffImage: "https://i.pravatar.cc/150?img=68", // Placeholder image
        designation: "Science Teacher",
        classHandling: "10 C",
        employeeId: "D-0056",
        level: "High School",
        totalAttendance: 81,
        leavesTaken: 4,
        fullName: "Naveen B",
        dateOfBirth: DateTime(1998, 11, 5),
        emailId: "nabeen1234@gmail.com",
        mobileNumber: "9090909090",
        bloodGroup: "O +ve",
        gender: "Male",
        status: "Permanent",
        academicYear: "2024-2025",
        employeeCode: "C5113171140490",
        dateOfJoining: "2 July, 2014",
        staffNumber: "134dcrf3098",
        address: "C/o 342, D.P Nagar, Bengaluru",
        // Additional fields not explicitly on UI but good for a profile
        emergencyContact: "9090909090",
        subjectsTaught: ["Physics", "Chemistry", "Biology"],
        qualifications: "M.Sc. in Science, B.Ed.",
      ),
      message: "Dummy teacher data loaded successfully.",
      status: "Success",
    );
  }

  factory TeacherModels.fromJson(Map<dynamic, dynamic> json) =>
      TeacherModels(
        data: TeacherProfileData.fromJson(json["data"]),
        message: json["message"],
        status: json["status"],
      );

  Map<dynamic, dynamic> toJson() => {
    "data": data.toJson(),
    "message": message,
    "status": status,
  };
}

class TeacherProfileData {
  TeacherProfileData({
    required this.name,
    required this.staffImage,
    required this.designation,
    required this.classHandling,
    required this.employeeId,
    required this.level,
    required this.totalAttendance,
    required this.leavesTaken,
    required this.fullName,
    required this.dateOfBirth,
    required this.emailId,
    required this.mobileNumber,
    required this.bloodGroup,
    required this.gender,
    required this.status,
    required this.academicYear,
    required this.employeeCode,
    required this.dateOfJoining,
    required this.staffNumber,
    required this.address,
    this.emergencyContact, // Optional
    this.subjectsTaught, // Optional
    this.qualifications, // Optional
  });

  String name;
  String staffImage;
  String designation;
  String classHandling;
  String employeeId;
  String level;
  int totalAttendance;
  int leavesTaken;
  String fullName;
  DateTime dateOfBirth;
  String emailId;
  String mobileNumber;
  String bloodGroup;
  String gender;
  String status;
  String academicYear;
  String employeeCode;
  String dateOfJoining;
  String staffNumber;
  String address;
  String? emergencyContact;
  List<String>? subjectsTaught;
  String? qualifications;

  factory TeacherProfileData.fromJson(Map<dynamic, dynamic> json) =>
      TeacherProfileData(
        name: json["name"],
        staffImage: json["staff_image"],
        designation: json["designation"],
        classHandling: json["class_handling"],
        employeeId: json["employee_id"],
        level: json["level"],
        totalAttendance: json["total_attendance"],
        leavesTaken: json["leaves_taken"],
        fullName: json["full_name"],
        dateOfBirth: DateTime.parse(json["date_of_birth"]),
        emailId: json["email_id"],
        mobileNumber: json["mobile_number"],
        bloodGroup: json["blood_group"],
        gender: json["gender"],
        status: json["status"],
        academicYear: json["academic_year"],
        employeeCode: json["employee_code"],
        dateOfJoining: json["date_of_joining"],
        staffNumber: json["staff_number"],
        address: json["address"],
        emergencyContact: json["emergency_contact"],
        subjectsTaught: json["subjects_taught"] == null
            ? []
            : List<String>.from(json["subjects_taught"].map((x) => x)),
        qualifications: json["qualifications"],
      );

  Map<dynamic, dynamic> toJson() => {
    "name": name,
    "staff_image": staffImage,
    "designation": designation,
    "class_handling": classHandling,
    "employee_id": employeeId,
    "level": level,
    "total_attendance": totalAttendance,
    "leaves_taken": leavesTaken,
    "full_name": fullName,
    "date_of_birth":
    "${dateOfBirth.year.toString().padLeft(4, '0')}-${dateOfBirth.month.toString().padLeft(2, '0')}-${dateOfBirth.day.toString().padLeft(2, '0')}",
    "email_id": emailId,
    "mobile_number": mobileNumber,
    "blood_group": bloodGroup,
    "gender": gender,
    "status": status,
    "academic_year": academicYear,
    "employee_code": employeeCode,
    "date_of_joining": dateOfJoining,
    "staff_number": staffNumber,
    "address": address,
    "emergency_contact": emergencyContact,
    "subjects_taught": subjectsTaught == null
        ? []
        : List<dynamic>.from(subjectsTaught!.map((x) => x)),
    "qualifications": qualifications,
  };
}