// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DecentralizedWhistleblowerPortal {

    struct Report {
        uint id;
        address reporter;
        string reportDetails;
        uint timestamp;
        bool resolved;
    }

    mapping(uint => Report) public reports;
    uint public reportCount;

    // Event emitted when a new report is submitted
    event ReportSubmitted(uint reportId, address indexed reporter, string reportDetails);

    // Event emitted when a report status is updated
    event ReportResolved(uint reportId, bool resolved);

    // Function to submit a new report
    function submitReport(string memory _reportDetails) public {
        reportCount++;
        reports[reportCount] = Report(reportCount, msg.sender, _reportDetails, block.timestamp, false);
        emit ReportSubmitted(reportCount, msg.sender, _reportDetails);
    }

    // Function to resolve a report (only an authorized entity can resolve)
    function resolveReport(uint _reportId) public {
        require(reports[_reportId].id != 0, "Report does not exist.");
        reports[_reportId].resolved = true;
        emit ReportResolved(_reportId, true);
    }

    // Function to get details of a specific report
    function getReport(uint _reportId) public view returns (uint, address, string memory, uint, bool) {
        require(reports[_reportId].id != 0, "Report does not exist.");
        Report memory r = reports[_reportId];
        return (r.id, r.reporter, r.reportDetails, r.timestamp, r.resolved);
    }

    // Function to get the total number of reports
    function getTotalReports() public view returns (uint) {
        return reportCount;
    }
}
