# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "SJ's Pet Grooming"            # the name at the top of every page
TAGLINE = "Tracks customers, pets, and appointments for dog grooming."
ICON = "scissors"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Sarah Williams"                       # your name, for the footer
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = "https://github.com/jwsarah46-bit/CIS4720_Williams_Sarah_CapStoneProject"                              # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "appointment"
ITEMS = "appointments"

BROWSE_TITLE = "All Appointments"
BROWSE_INTRO = "View all grooming appointments."

DETAIL_RELATED_TITLE = "Customer Contact Information"
DETAIL_RELATED_EMPTY = "Customer information not found."

SEARCH_HINT = "Search by customer name, pet name, groomer, or service"

REPORT_TITLE = "Groomer Appointments"
REPORT_INTRO = "Total appointments per groomer."

ADD_TITLE = "Add an Appointment"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
ADD_FORM = [
      {"name": "appointment_date", "label": "Appointment Date",
     "type": "date", "required": True},

    {"name": "pet_id", "label": "Pet",
     "type": "select", "options": "queries/add_options.sql",
     "required": True},

    {"name": "groomer_id", "label": "Groomer",
     "type": "select", "options": "queries/groomers.sql",
     "required": True},

    {"name": "service_id", "label": "Service",
     "type": "select", "options": "queries/services.sql",
     "required": True}
]
