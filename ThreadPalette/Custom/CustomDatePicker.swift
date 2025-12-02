import SwiftUI

let dateFormatter: DateFormatter = {
    let df = DateFormatter()
    df.dateFormat = "MM/dd/yyyy"
    return df
}()

struct CustomDatePickerSheet: View {
    @Binding var selectedDate: Date
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Text("Select Date")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Color("textMain"))
                    .padding(.top, 30)
                Spacer()
                DatePicker(
                    "Select Date",
                    selection: $selectedDate,
                    displayedComponents: .date
                )
                .datePickerStyle(.wheel)
                .labelsHidden()
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Text("Done")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(Color("whiteMain"))
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color("accentMain"))
                        .cornerRadius(10)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color("backgroundMain"))
        }
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
    }
}

struct CustomDatePickerButton: View {
    @Binding var date: Date
    @State private var showDatePicker = false
    
    var body: some View {
        Button {
            showDatePicker = true
        } label: {
            HStack {
                Text(dateFormatter.string(from: date))
                    .font(.system(size: 16))
                    .foregroundStyle(Color("textMain"))
                Spacer()
                Image(systemName: "calendar")
                    .foregroundStyle(Color("primaryMain"))
            }
        }
        .darkFramed()
        .sheet(isPresented: $showDatePicker) {
            CustomDatePickerSheet(selectedDate: $date)
        }
    }
}

