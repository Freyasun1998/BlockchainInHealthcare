// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Patient {

    // Define a struct to represent the medical history of a patient.
    struct MedicalHistory {
        string doctorName;
        uint time;
        string judgement;
        string treatment;
    }

    // Define a struct to represent a patient's profile, including their address, name, age, and an array of their medical histories.
    struct PatientProfile {
        address patientAddress;
        string name;
        int age;
        MedicalHistory[] medicalHistory; // Added an array of medical histories.
    }

    // Declare a public variable to store the patient's profile.
    PatientProfile public patient;

    // Define a constructor to initialize the patient's profile with their address, name, and age.
    constructor(string memory _patientname, int _patientage) public {
        patient.patientAddress = msg.sender;
        patient.name = _patientname;
        patient.age = _patientage;
    }

    // Define a function to add a new medical history to the patient's profile.
    // The function takes three string parameters `_doctorName`, `_judgement`, and `_treatment`, which represent the doctor's name, medical judgement, and medical treatment, respectively.
    function addMedicalHistory(string memory _doctorName, string memory _judgement, string memory _treatment) public {
        // Require that only the patient can modify their medical history.
        require(msg.sender == patient.patientAddress, "Only the patient can modify this medical history");
        // Require that the medical judgement and treatment are not empty strings.
        require(bytes(_judgement).length > 0, "Medical judgement cannot be empty");
        require(bytes(_treatment).length > 0, "Medical treatment cannot be empty");

        // Create a new `MedicalHistory` object with the given doctor's name, current timestamp, medical judgement, and medical treatment.
        MedicalHistory memory newHistory = MedicalHistory({
            doctorName: _doctorName,
            time: block.timestamp,
            judgement: _judgement,
            treatment: _treatment
        });
        // Add the new `MedicalHistory` object to the patient's array of medical histories.
        patient.medicalHistory.push(newHistory);
    }

    // Define a function to retrieve a specific medical history from the patient's profile.
    // The function takes a uint parameter `index`, which represents the index of the medical history to retrieve.
    // The function is a view function, which means it does not modify the state of the contract.
    // The function returns the doctor's name, timestamp, medical judgement, and medical treatment for the specified medical history.
    function getMedicalHistory(uint index) public view returns (string memory doctorName, uint time, string memory judgement, string memory treatment) {
        // Retrieve the `MedicalHistory` object at the specified index from the patient's array of medical histories.
        MedicalHistory memory history = patient.medicalHistory[index];
        // Return the doctor's name, timestamp, medical judgement, and medical treatment for the `MedicalHistory` object.
        return (history.doctorName, history.time, history.judgement, history.treatment);
    }

}
