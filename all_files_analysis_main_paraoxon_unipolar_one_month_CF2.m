addpath("C:\\Users\\boyeraym\\Desktop\\florent\\PSWE_code\\lab_scripts");
addpath("C:\\Users\\boyeraym\\Desktop\\florent\\PSWE_code\\personnal_scripts");
addpath("C:\Users\boyeraym\Desktop\florent\PSWE_code\personnal_scripts\epilepsy_detection");
addpath("C:\Users\boyeraym\Desktop\florent\PSWE_code\personnal_scripts\mains\epileptic_detection_main");
NvisionPath = genpath("L:\Nvision28");
addpath(NvisionPath);

fileHdlr = file_handler();

NTFilePathMap = containers.Map; % Key = animal name; value = filePath
NTFileName = containers.Map; % Key = animal name; value = filePath
NTQuietSegmentMap = containers.Map; % Key = animal name; value = filePath
NTChannelSegmentToKeepMap = containers.Map; % Key = animal name; value = Map in which [key : chanName; value = time to stop the recording]
NTChannelDeleteMap = containers.Map; % Key = animal name;  value = list of channel names to delete
NTChannelToRenameMap = containers.Map; % Key = animal name;  value = Map in which [key : chanName; value = new chanName]
netFolderSeizureDetection = "L:\Nvision28\Networks";

experimentPathFolder = "L:\results\paraoxon_poisonning\config2";

% cf2 ------------------------------------------- ONE MONTh / 3 WEEKS DATA
% -----------------------------------------------------------------------------------------------------------
% -----------------------------------------------------------------------------------------------------------------------
filePath = "L:\data\Matlab converted files NOTCH ONLY\paraoxon_poisoned\male\an080721 (rat2)\unipolar\config2";
fileName = "an080721 (rat2) pOn290621 Rday270721 unipolar cf2 StR15h58 [1h30 REC SELECTION].mat";
NTFilePathMap('an080721') = filePath;
NTFileName('an080721') = fileName;
an080721QuietMap = containers.Map;
quietSegTime = ["1:200"];

an080721QuietMap('R_Epi_A') = quietSegTime;
an080721QuietMap('R_Epi_P') = quietSegTime;
an080721QuietMap('Hipp_R') = quietSegTime;
an080721QuietMap('mPFC_R') = quietSegTime;
an080721QuietMap('mPFC_L') = quietSegTime;
an080721QuietMap('V1_R') = quietSegTime;
an080721QuietMap('LEC_R') = quietSegTime;
an080721QuietMap('LEC_L') = quietSegTime;

NTQuietSegmentMap('an080721') = an080721QuietMap;

filePath = "L:\data\Matlab converted files NOTCH ONLY\paraoxon_poisoned\male\an110721 (rat3)\unipolar\config2";
fileName = "an110721 (rat3) pOn290621 Rday180721 unipolar cf2 Sr15h02 [2h30 RECSel].mat";
NTFilePathMap('an110721') = filePath;
NTFileName('an110721') = fileName;
an110721QuietMap = containers.Map;
quietSegTime = ["1:200"];

an110721QuietMap('R_Epi_A') = quietSegTime;
an110721QuietMap('R_Epi_P') = quietSegTime;
an110721QuietMap('Hipp_R') = quietSegTime;
an110721QuietMap('mPFC_R') = quietSegTime;
an110721QuietMap('mPFC_L') = quietSegTime;
an110721QuietMap('V1_R') = quietSegTime;
an110721QuietMap('LEC_R') = quietSegTime;
an110721QuietMap('LEC_L') = quietSegTime;

NTQuietSegmentMap('an110721') = an110721QuietMap;

filePath = "L:\data\Matlab converted files NOTCH ONLY\paraoxon_poisoned\male\an130721 (rat5)\unipolar\config2";
fileName = "an130721 (rat5) pOn290621 Rday190721 unipolar cf2 Sr14h38 [2h30 REC SELECTION].mat";
NTFilePathMap('an130721') = filePath;
NTFileName('an130721') = fileName;
an130721QuietMap = containers.Map;
quietSegTime = ["1:200"];

an130721QuietMap('R_Epi_A') = quietSegTime;
an130721QuietMap('R_Epi_P') = quietSegTime;
an130721QuietMap('Hipp_R') = quietSegTime;
an130721QuietMap('mPFC_R') = quietSegTime;
an130721QuietMap('mPFC_L') = quietSegTime;
an130721QuietMap('V1_R') = quietSegTime;
an130721QuietMap('LEC_R') = quietSegTime;
an130721QuietMap('LEC_L') = quietSegTime;

NTQuietSegmentMap('an130721') = an130721QuietMap;

filePath = "L:\data\Matlab converted files NOTCH ONLY\paraoxon_poisoned\male\an140721 (rat6)\unipolar\config2"; %V
fileName = "an140721 (rat6) pOn290621 Rday010821 unipolar cf2 Sr13h12.mat";
NTFilePathMap('an140721') = filePath;
NTFileName('an140721') = fileName;
an140721QuietMap = containers.Map;
quietSegTime = ["1:200"];
intervalToKeep = [1,5340]; %%%%%%%%%%%%%%%%%%%%%

an140721QuietMap('R_Epi_A') = quietSegTime;
an140721QuietMap('R_Epi_P') = quietSegTime;
an140721QuietMap('Hipp_R') = quietSegTime;
an140721QuietMap('mPFC_R') = quietSegTime;
an140721QuietMap('mPFC_L') = quietSegTime;
an140721QuietMap('V1_R') = quietSegTime;
an140721QuietMap('LEC_R') = quietSegTime;
an140721QuietMap('LEC_L') = quietSegTime;

NTQuietSegmentMap('an140721') = an140721QuietMap;

an140721StopMap = containers.Map;
an140721StopMap('R_Epi_A') = intervalToKeep;
an140721StopMap('R_Epi_P') = intervalToKeep;
an140721StopMap('Hipp_R') = intervalToKeep;
an140721StopMap('mPFC_R') = intervalToKeep;
an140721StopMap('mPFC_L') = intervalToKeep;
an140721StopMap('V1_R') = intervalToKeep;
an140721StopMap('LEC_R') = intervalToKeep;
an140721StopMap('LEC_L') = intervalToKeep;

NTChannelSegmentToKeepMap('an140721') = an140721StopMap;

filePath = "L:\data\Matlab converted files NOTCH ONLY\paraoxon_poisoned\male\an150721 (rat7)\unipolar\config2";
fileName = "an150721 (rat7) pOn060721 Rday010821 unipolar cf2 Sr17h21.mat";
NTFilePathMap('an150721') = filePath;
NTFileName('an150721') = fileName;
an150721QuietMap = containers.Map;
quietSegTime = ["1:200"];

an150721QuietMap('R_Epi_A') = quietSegTime;
an150721QuietMap('R_Epi_P') = quietSegTime;
an150721QuietMap('Hipp_R') = quietSegTime;
an150721QuietMap('mPFC_R') = quietSegTime;
an150721QuietMap('mPFC_L') = quietSegTime;
an150721QuietMap('V1_R') = quietSegTime;
an150721QuietMap('LEC_R') = quietSegTime;
an150721QuietMap('LEC_L') = quietSegTime;

NTQuietSegmentMap('an150721') = an150721QuietMap;


filePath = "L:\data\Matlab converted files NOTCH ONLY\paraoxon_poisoned\male\an180721 (rat8)\unipolar\config2";
fileName = "an180721 (rat8) pOn060721 Rday020821 unipolar cf2 Sr13h07 [REC SELECTION FROM 15h30 to 18h30].mat";
NTFilePathMap('an180721') = filePath;
NTFileName('an180721') = fileName;
an180721QuietMap = containers.Map;
quietSegTime = ["1:200"];

an180721QuietMap('R_Epi_A') = quietSegTime;
an180721QuietMap('R_Epi_P') = quietSegTime;
an180721QuietMap('Hipp_R') = quietSegTime;
an180721QuietMap('mPFC_R') = quietSegTime;
an180721QuietMap('mPFC_L') = quietSegTime;
an180721QuietMap('V1_R') = quietSegTime;
an180721QuietMap('LEC_R') = quietSegTime;
an180721QuietMap('LEC_L') = quietSegTime;

NTQuietSegmentMap('an180721') = an180721QuietMap;


filePath = "L:\data\Matlab converted files NOTCH ONLY\paraoxon_poisoned\male\an200721 (rat9)\unipolar\config2";
fileName = "an200721 (rat9) pOn060721 Rday250721 unipolar cf2 Sr14h11 [REC SELECTION FROM 15h30 to 18h30].mat";
NTFilePathMap('an200721') = filePath;
NTFileName('an200721') = fileName;
an200721QuietMap = containers.Map;
quietSegTime = ["1:200"];

an200721QuietMap('R_Epi_A') = quietSegTime;
an200721QuietMap('R_Epi_P') = quietSegTime;
an200721QuietMap('Hipp_R') = quietSegTime;
an200721QuietMap('mPFC_R') = quietSegTime;
an200721QuietMap('mPFC_L') = quietSegTime;
an200721QuietMap('V1_R') = quietSegTime;
an200721QuietMap('LEC_R') = quietSegTime;
an200721QuietMap('LEC_L') = quietSegTime;

NTQuietSegmentMap('an200721') = an200721QuietMap;


filePath = "L:\data\Matlab converted files NOTCH ONLY\paraoxon_poisoned\male\an220721 (rat10)\unipolar\config2";
fileName = "an220721 (rat10) pOn060721 Rday040821 unipolar cf2 Sr14h42 [Rec Selection 3h10].mat";
NTFilePathMap('an220721') = filePath;
NTFileName('an220721') = fileName;
an220721QuietMap = containers.Map;
quietSegTime = ["1:200"];
intervalToKeep = [1,2280]; %%%%%%%%%%%%%%%%%%%%%

an220721QuietMap('R_Epi_A') = quietSegTime;
an220721QuietMap('R_Epi_P') = quietSegTime;
an220721QuietMap('Hipp_R') = quietSegTime;
an220721QuietMap('mPFC_R') = quietSegTime;
an220721QuietMap('V1_R') = quietSegTime;
an220721QuietMap('LEC_R') = quietSegTime;

NTQuietSegmentMap('an220721') = an220721QuietMap;

an220721StopMap = containers.Map;
an220721StopMap('mPFC_R') = intervalToKeep;

NTChannelSegmentToKeepMap('an220721') = an220721StopMap;


filePath = "L:\data\Matlab converted files NOTCH ONLY\paraoxon_poisoned\male\an250721 (rat11)\unipolar\config2";
fileName = "an250721 (rat11) pOn060721 Rday060821 unipolar cf2 Sr14h52 [REC SELECTION 15h30 to 18h30].mat";
NTFilePathMap('an250721') = filePath;
NTFileName('an250721') = fileName;
an250721QuietMap = containers.Map;
quietSegTime = ["1:200"];

an250721QuietMap('R_Epi_A') = quietSegTime;
an250721QuietMap('R_Epi_P') = quietSegTime;
an250721QuietMap('Hipp_R') = quietSegTime;
an250721QuietMap('mPFC_R') = quietSegTime;
an250721QuietMap('mPFC_L') = quietSegTime;
an250721QuietMap('V1_R') = quietSegTime;
an250721QuietMap('LEC_R') = quietSegTime;
an250721QuietMap('LEC_L') = quietSegTime;

NTQuietSegmentMap('an250721') = an250721QuietMap;


filePath = "L:\data\Matlab converted files NOTCH ONLY\paraoxon_poisoned\male\an270721 (rat12)\unipolar\config2";
fileName = "an270721 (rat12) pOn060721 Rday050821 unipolar cf2 Sr14h48 [REC SELEC 15h30 to 18h30].mat";
NTFilePathMap('an270721') = filePath;
NTFileName('an270721') = fileName;
an270721QuietMap = containers.Map;
quietSegTime = ["1:200"];

an270721QuietMap('R_Epi_A') = quietSegTime;
an270721QuietMap('R_Epi_P') = quietSegTime;
an270721QuietMap('Hipp_R') = quietSegTime;
an270721QuietMap('mPFC_R') = quietSegTime;
an270721QuietMap('mPFC_L') = quietSegTime;
an270721QuietMap('V1_R') = quietSegTime;
an270721QuietMap('LEC_R') = quietSegTime;
an270721QuietMap('LEC_L') = quietSegTime;

NTQuietSegmentMap('an270721') = an270721QuietMap;

begInt = 0; %begining of the interval in format hhmmss
endInt = 0; %end of the interval in format hhmmss
begIntAr = ["-1", "-1", "-1", "-1", "-1", "-1", "-1", "-1", "-1", "-1"];
endIntAr = ["-1", "-1", "-1", "-1", "-1", "-1", "-1", "-1", "-1", "-1"];
channelNames = [];%["cortex_R", "cortex_L", "mPFC", "V1", "LEC"];

%%%%% Original used for test
minimalTimeFlatSignal = 3;
variabilityCoefficient = 3; %Only 3 times above mean +- std are considered electrophysiological signal that are not flat

LP   = 100;
HP   = 1;
threshold = 1;
UseFeats = 28;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%
% PSWE SLOW WAVE param
PSWEHighTresh = 5; %Maximum frequency for a MPF segment
PSWELowThresh = 1; %Minimum frequency for a MPF segment
PSWEsecondary_thresh = 1;
eventMinimumDuration = 10;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

filterDataForPSWE = true;
highPass = 1;
lowPass = 45;

% an050520R150520D.remove_channels(["LEC"]);
% % an090520R190520D.remove_channels(["LEC"]);
% 
% intervalToKeep = [1,1310];
% an040320R140320D.single_channel_subset_recording_update('LEC', intervalToKeep);
% 
% day7SHR.rename_channel_in_group("epi_R", "R_Epi");

%epi_R

fileHdlr.generate_multiple_mapp_recording(NTFilePathMap, NTFileName, NTQuietSegmentMap, NTChannelSegmentToKeepMap,...
                NTChannelDeleteMap, NTChannelToRenameMap, experimentPathFolder, minimalTimeFlatSignal, variabilityCoefficient, LP, HP, threshold, ...
                UseFeats, PSWEHighTresh, PSWELowThresh, PSWEsecondary_thresh, eventMinimumDuration, filterDataForPSWE, highPass, lowPass, netFolderSeizureDetection);



