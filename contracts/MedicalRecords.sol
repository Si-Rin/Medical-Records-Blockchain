// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract MedicalRecords {
    struct Patient {
        string firstName;
        string lastName;
        string phone;
        string email;
        string[] documentCIDs; // CID IPFS des images / PDF
    }

    Patient[] private patients; // l'identifiant d'un patient = sa position dans le tableau

    event PatientAdded(uint256 indexed id, string firstName, string lastName);

    function addPatient(
        string memory _firstName,
        string memory _lastName,
        string memory _phone,
        string memory _email
    ) public returns (uint256 id) {
        require(bytes(_firstName).length > 0, "Prenom requis");
        id = patients.length;
        Patient storage p = patients.push();
        p.firstName = _firstName;
        p.lastName = _lastName;
        p.phone = _phone;
        p.email = _email;
        emit PatientAdded(id, _firstName, _lastName);
    }

    function addDocument(uint256 _id, string memory _cid) public {
        require(_id < patients.length, "Patient inconnu");
        patients[_id].documentCIDs.push(_cid);
    }

    function getPatient(uint256 _id) public view returns (
        string memory firstName,
        string memory lastName,
        string memory phone,
        string memory email,
        string[] memory documentCIDs
    ) {
        require(_id < patients.length, "Patient inconnu");
        Patient storage p = patients[_id];
        return (p.firstName, p.lastName, p.phone, p.email, p.documentCIDs);
    }

    function getPatientCount() public view returns (uint256) {
        return patients.length;
    }
}
