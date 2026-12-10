Documentation of Gen-AI Tool Use

In accordance with the assignment guidelines, this document outlines how Generative AI (specifically Claude) was used to support the completion of this technical assignment.
1. Tools Used and Tasks

I used an AI assistant (Claude) for the following tasks:

    Coding and Debugging: Writing the initial R scripts for data retrieval (caramba), modeling (SoilR), and calibration (FME). Debugging environment errors related to renv and GitHub authentication.
    Data Structuring: Assisting in writing the dplyr code to filter the CAROB dataset for Vihiga County and select the appropriate variables.
    Drafting and Formatting: Structuring the README.md and formatting the technical note and investment case to meet the specific deliverables list.

2. Examples of Prompts That Mattered Most

    "I have downloaded the CAROB dataset for Vihiga, but my R script keeps saying 'undefined columns selected' when I try to select yield and manure. How can I inspect the exact column names?"
    "Help me set up a two-pool first-order SOC model using the SoilR package. I need to run three scenarios: fertilizer only, manure only, and manure + fertilizer over 10 years."
    "My model calibration using FME is returning a negative R2. How do I explain this in my technical note honestly, given that I am calibrating against a literature-derived target instead of field data?"

3. What Was Accepted, Changed, or Rejected

    Accepted: I accepted the foundational R code for the SoilR::TwopParallelModel and the FME::modFit calibration function, as it correctly applied the mathematical logic of first-order kinetics. I also accepted the initial county recommendation (Vihiga) based on the AI's analysis of the CAROB data coverage.
    Changed: The AI initially guessed the column names for the CAROB dataset (e.g., OM_type, planting_date). When these threw errors, I checked the dataset manually using colnames() and updated the script to match the actual CAROB variables. Additionally, the AI initially suggested a lower average yield; I updated the model inputs to reflect the actual calculated mean from the Vihiga dataset (6,719 kg/ha).
    Rejected: The AI initially suggested setting up a GitHub repository using the command line, which kept throwing 403 token errors. I rejected this approach and used the RStudio Git interface to successfully authenticate and push the commits. I also rejected an initial model setup that included complex climate modifiers, as the assignment specifically asked for a simple model.

4. How I Checked the Outputs

    Code: Every script provided by the AI was run line-by-line in RStudio. I verified the outputs by checking the summary() of the cleaned data (verifying that 400 records were retained) and visually inspecting the resulting SOC plots to ensure Scenario C (Manure + Fertilizer) showed the expected higher carbon trajectory.
    Text: I read through all generated text to ensure it directly referenced my specific model outputs (e.g., the exact (k_1) and (k_2) parameters from my calibration) and accurately reflected the limitations of using a literature-derived SOC baseline.