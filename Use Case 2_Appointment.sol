// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Appointment {

    // Define a struct to represent an appointment, which includes an appointment number, scheduled time, health worker address, client address, client check-in status, and cancellation status.
    struct Appointment {
        uint appointmentNumber;
        uint scheduledTime;
        address healthWorker;
        address client;
        bool clientCheckedIn;
        bool canceled;
    }

    // Declare a mapping that maps appointment numbers to appointments. This mapping will store all the appointments.
    mapping (uint => Appointment) public appointments;

    // Declare a public variable to store the next available appointment number.
    uint public nextAppointmentNumber = 0;

    // Define a function to book a new appointment.
    // The function takes three parameters: `_scheduledTime`, `_healthWorker`, and `_client`, which represent the scheduled time of the appointment, the health worker's address, and the client's address, respectively.
    function bookAppointment(uint _scheduledTime, address _healthWorker, address _client) public {
        // Create a new `Appointment` object with the given appointment number, scheduled time, health worker's address, client's address, client check-in status, and cancellation status.
        Appointment memory newAppointment = Appointment({
            appointmentNumber: nextAppointmentNumber,
            scheduledTime: _scheduledTime,
            healthWorker: _healthWorker,
            client: _client,
            clientCheckedIn: false,
            canceled: false
        });
        // Add the new `Appointment` object to the mapping of appointments.
        appointments[nextAppointmentNumber] = newAppointment;
        // Increment the next appointment number.
        nextAppointmentNumber++;
    }

    // Define a function to check in the client for an appointment.
    // The function takes one parameter `_appointmentNumber`, which represents the appointment number of the appointment to check in for.
    function checkInClient(uint _appointmentNumber) public {
        // Retrieve the `Appointment` object from the mapping of appointments.
        Appointment storage currentAppointment = appointments[_appointmentNumber];
        // Check if the appointment exists and is not canceled.
        require(currentAppointment.appointmentNumber == _appointmentNumber, "Appointment does not exist");
        require(!currentAppointment.canceled, "Appointment has been canceled");
        // Check if the client is the one who made the appointment.
        require(msg.sender == currentAppointment.client, "Only the client can check in for the appointment");
        // Check if the client has not checked in yet.
        require(!currentAppointment.clientCheckedIn, "Client has already checked in for the appointment");
        // Mark the client as checked in.
        currentAppointment.clientCheckedIn = true;
    }

    // Define a function to cancel an appointment.
    // The function takes one parameter `_appointmentNumber`, which represents the appointment number of the appointment to cancel.
    function cancelAppointment(uint _appointmentNumber) public {
        // Retrieve the `Appointment` object from the mapping of appointments.
        Appointment storage appointment = appointments[_appointmentNumber];
        // Check if the appointment exists and is not canceled.
        require(appointment.appointmentNumber == _appointmentNumber, "Appointment does not exist");
        require(!appointment.canceled, "Appointment has already been canceled");
        // Check if the client is the one who made the appointment.
        require(msg.sender == appointment.client, "Only the client can cancel the appointment");
        // Mark the appointment as canceled.
        appointment.canceled = true;
    }

}
