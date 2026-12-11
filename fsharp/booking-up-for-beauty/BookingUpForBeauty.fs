module BookingUpForBeauty

// The following line is needed to use the DateTime type
open System
open System.Globalization

let schedule (appointmentDateDescription: string) : DateTime =
    DateTime.Parse(appointmentDateDescription)

let hasPassed (appointmentDate: DateTime) : bool = appointmentDate < DateTime.Now

let isAfternoonAppointment (appointmentDate: DateTime) : bool =
    appointmentDate.Hour >= 12 && appointmentDate.Hour < 18

let description (appointmentDate: DateTime) : string =
    // Explicit format with the invariant culture: newer ICU data puts a narrow
    // no-break space before AM/PM in en-US, which the tests do not expect
    let formatted = appointmentDate.ToString("M/d/yyyy h:mm:ss tt", CultureInfo.InvariantCulture)
    sprintf "You have an appointment on %s." formatted

let anniversaryDate () : DateTime =
    let thisYear = DateTime.Now.Year
    DateTime(2019, 9, 15, 0, 0, 0).AddYears(thisYear - 2019)
