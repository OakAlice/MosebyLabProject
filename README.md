# Code for assisting Moseby research group at UNSW

I am assisting the UNSW Sydney Moseby lab to undertake accelerometer-based animal behaviour classification on data from rabbits, numbats, and bilbies. This repo contains the relavant code and worklog from this collaboration.

## Publication status
*Work is in progress...*

## Data notes
All labelled data was obtained from captive holds while deployment data was from free-roaming individuals. All data was collected by the UNSW team. Training individuals were not necessarily the same individuals as the wild deployment individuals. Video data was collected with camera traps, capturing short (<30sec) videos. Accelerometer data was collected continuously at 25 Hz and **XX?** sensitivity with Technosmart devices. 

## Summary
Data was created by matching data sources (accel and video). These were aligned in R to account for time discrepency and drift, and then imported into the custom matlab for annotation. This work was done by Brendan via the scripts in the [DevelopTrainingData](https://github.com/OakAlice/MosebyLabProject/tree/main/Scripts/DevelopTrainingData) folder.

Using the labelled data provided, I used the machine learning methods developed in the [aniML workflow](https://github.com/OakAlice/AniML/tree/main) to generate machine learning behavioural classification models. Scripts were customised to relabel and refine annotations, otherwise a mainly default workflow was used. A log of the decisions and results during this process is outlined in the [Worklog](https://github.com/OakAlice/MosebyLabProject/tree/main/Notes/Worklog.docx). Performance outcomes and final models are saved in the [Outputs](https://github.com/OakAlice/MosebyLabProject/tree/main/Output) folder. 




