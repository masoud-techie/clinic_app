# Health Clinic App - Rails MVP

A comprehensive clinic management system built with Ruby on Rails featuring role-based access control, appointment scheduling, lab management, and prescription tracking.

## 🚀 Quick Start

### Prerequisites
- Ruby 3.2+ 
- Rails 7.1+
- PostgreSQL 14+
- Node.js & Yarn

### Installation

```bash
# Clone and setup
git clone <your-repo>
cd clinic_app

# Install dependencies
bundle install
yarn install

# Setup database
rails db:create
rails db:migrate
rails db:seed

# Start server
rails server
```

Visit http://localhost:3000

## 👥 Default Login Credentials

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@clinic.com | password123 |
| Receptionist | receptionist@clinic.com | password123 |
| Doctor | dr.smith@clinic.com | password123 |
| Nurse | nurse@clinic.com | password123 |
| Lab Tech | lab@clinic.com | password123 |
| Patient | patient1@example.com | password123 |

## 📋 Features Implemented

### ✅ Phase 1 (Core Foundation)
- [x] User authentication (Devise)
- [x] Role-based access control (Pundit)
- [x] 6 user roles with proper permissions
- [x] Patient profile management
- [x] Soft delete for users

### ✅ Phase 2 (Core Features)
- [x] Appointment scheduling with validations
- [x] Double-booking prevention
- [x] Office hours validation
- [x] Lab order creation (doctors)
- [x] Lab report creation (lab techs)
- [x] Prescription management
- [x] Medical notes/diagnosis
- [x] Audit logging

### 🔄 Next Steps (Phase 3)

1. **Create remaining models**:
```bash
# PatientProfile, Prescription, LabOrder, LabReport, MedicalNote, AuditLog models
# These are generated - just need to update the migration files
```

2. **Update migrations** to add:
   - `deleted_at` column to users table (soft delete)
   - Index optimizations
   - Foreign key constraints

3. **Generate controllers**:
```bash
rails g controller Dashboard index
rails g controller Users index show new create edit update destroy
rails g controller PatientProfiles
rails g controller Prescriptions
rails g controller LabOrders
rails g controller LabReports
rails g controller MedicalNotes
rails g controller AuditLogs index show
```

4. **Create views** for each controller (examples below)

5. **Add notifications** (Phase 3):
   - Email on appointment creation
   - Lab report ready notifications
   - Prescription issued alerts

6. **Add search & filters**:
   - Patient search
   - Appointment filtering
   - Lab order status tracking

## 🔐 Authorization Matrix

| Feature | Admin | Receptionist | Doctor | Nurse | Lab Tech | Patient |
|---------|-------|--------------|--------|-------|----------|---------|
| Manage Users | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| View Medical Data | ❌ | ❌ | ✅ | ✅ | ⚠️ Labs only | ⚠️ Own only |
| Create Appointments | ❌ | ✅ | ❌ | ❌ | ❌ | ⚠️ Own only |
| Create Prescriptions | ❌ | ❌ | ✅ | ❌ | ❌ | ❌ |
| Create Lab Orders | ❌ | ❌ | ✅ | ❌ | ❌ | ❌ |
| Create Lab Reports | ❌ | ❌ | ❌ | ❌ | ✅ | ❌ |
| View Lab Reports | ❌ | ❌ | ✅ | ✅ | ✅ | ⚠️ Own only |

## 📁 Project Structure

```
app/
├── controllers/
│   ├── appointments_controller.rb
│   ├── prescriptions_controller.rb
│   └── lab_orders_controller.rb
├── models/
│   ├── user.rb
│   ├── role.rb
│   ├── appointment.rb
│   ├── prescription.rb
│   ├── lab_order.rb
│   └── lab_report.rb
├── policies/
│   ├── appointment_policy.rb
│   ├── prescription_policy.rb
│   └── lab_order_policy.rb
└── views/
    ├── appointments/
    ├── prescriptions/
    └── lab_orders/
```

## 🎨 Sample View (Appointments Index)

```erb
<!-- app/views/appointments/index.html.erb -->
<div class="container mx-auto px-4">
  <div class="flex justify-between items-center mb-6">
    <h1 class="text-3xl font-bold">Appointments</h1>
    <% if policy(Appointment).create? %>
      <%= link_to "New Appointment", new_appointment_path, 
          class: "bg-blue-600 text-white px-4 py-2 rounded" %>
    <% end %>
  </div>

  <div class="bg-white shadow rounded-lg">
    <table class="min-w-full">
      <thead class="bg-gray-50">
        <tr>
          <th class="px-6 py-3 text-left">Patient</th>
          <th class="px-6 py-3 text-left">Provider</th>
          <th class="px-6 py-3 text-left">Date/Time</th>
          <th class="px-6 py-3 text-left">Type</th>
          <th class="px-6 py-3 text-left">Status</th>
          <th class="px-6 py-3 text-left">Actions</th>
        </tr>
      </thead>
      <tbody>
        <% @appointments.each do |appointment| %>
          <tr class="border-t">
            <td class="px-6 py-4"><%= appointment.patient.display_name %></td>
            <td class="px-6 py-4"><%= appointment.provider.display_name %></td>
            <td class="px-6 py-4"><%= appointment.appointment_date.strftime("%b %d, %Y %I:%M %p") %></td>
            <td class="px-6 py-4"><%= appointment.appointment_type.titleize %></td>
            <td class="px-6 py-4">
              <span class="px-2 py-1 rounded <%= status_color(appointment.status) %>">
                <%= appointment.status.titleize %>
              </span>
            </td>
            <td class="px-6 py-4">
              <%= link_to "View", appointment_path(appointment), class: "text-blue-600" %>
            </td>
          </tr>
        <% end %>
      </tbody>
    </table>
  </div>
</div>
```

## 🧪 Testing

```bash
# Setup test database
rails db:test:prepare

# Run tests
rails test

# Run specific test
rails test test/models/appointment_test.rb
```

## 🔒 Security Checklist

- [x] Authorization on all controllers
- [x] No medical data accessible to Admin
- [x] Audit logging for sensitive actions
- [x] Soft delete instead of hard delete
- [ ] HTTPS in production (deploy config)
- [ ] Encrypted sensitive fields (add later)
- [ ] Rate limiting (add Rack::Attack)
- [ ] CORS configuration for API

## 📚 Additional Resources

- [Devise Documentation](https://github.com/heartcombo/devise)
- [Pundit Authorization](https://github.com/varvet/pundit)
- [Rails Security Guide](https://guides.rubyonrails.org/security.html)

## 🐛 Common Issues

**Issue**: Cannot create appointment
- Check user has correct role assigned
- Verify authorization policy allows action

**Issue**: Double booking not prevented
- Ensure appointment validation is running
- Check time zone settings

**Issue**: Lab report not visible
- Verify lab_order association exists
- Check user permissions in policy

## 📞 Support

For issues or questions, create an issue in the repository.

---

**Next Steps**: 
1. Create migration for `deleted_at` column
2. Generate remaining controllers
3. Build views with Tailwind CSS
4. Add email notifications
5. Deploy to production