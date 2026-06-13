addpath("C:\\Users\\boyeraym\\Desktop\\florent\\PSWE_code\\lab_scripts");
addpath("C:\\Users\\boyeraym\\Desktop\\florent\\PSWE_code\\personnal_scripts");
addpath("C:\Users\boyeraym\Desktop\florent\PSWE_code\personnal_scripts\epilepsy_detection");
addpath("C:\Users\boyeraym\Desktop\florent\PSWE_code\personnal_scripts\mains\epileptic_detection_main");
addpath("C:\\Users\\boyeraym\\Desktop\\florent\\PSWE_code\\personnal_scripts\\electrophysiological_recording_modelisation");
addpath("C:\\Users\\boyeraym\\Desktop\\florent\\PSWE_code\\personnal_scripts\\experiment_modelisation");
NvisionPath = genpath("L:\Nvision28");
addpath(NvisionPath);


groupData = group_day_data();
fileHdlr = file_handler();
% experimentPath = "L:\results\paraoxon_poisonning\config2";%"L:\results\paraoxon_poisonning\cf2_test_multi_corre";%"L:\results\paraoxon_poisonning\cf2_test_multi_corre";%"L:\results\paraoxon_poisonning\config2";
% correlogramPath = "L:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\correlograms";
% resultsPath = "L:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\other_metrics";
% MPFmapPath = "L:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\adj_MPF_With_without_PSWE_calc";
% fileHdlr.create_repository(MPFmapPath);
% epilepsyFeatureFolder = "L:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\seizure_feature_folder";
% pathCorrel = "L:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\correl_calc";

%changing to E because L doens't work anymore
experimentPath = "E:\results\paraoxon_poisonning\config2";%"L:\results\paraoxon_poisonning\cf2_test_multi_corre";%"L:\results\paraoxon_poisonning\cf2_test_multi_corre";%"L:\results\paraoxon_poisonning\config2";
correlogramPath = "E:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\correlograms";
resultsPath = "E:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\other_metrics";
MPFmapPath = "E:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\adj_MPF_With_without_PSWE_calc";
fileHdlr.create_repository(MPFmapPath);
epilepsyFeatureFolder = "E:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\seizure_feature_folder";
pathCorrel = "E:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\correl_calc";

fileHdlr.create_repository(pathCorrel);

groupData.add_whole_repository_into_group(experimentPath);
groupData.generate_PSWE_manager_all_maps();
%groupData.calculate_adjacent_maps_all_rec();

groupData.calculate_PSWE_metrics();

quietSegTime = ["1:200"];
QuietMap = containers.Map;
QuietMap('R_Epi_A') = quietSegTime;
QuietMap('R_Epi_P') = quietSegTime;
QuietMap('Hipp_R') = quietSegTime;
QuietMap('mPFC_R') = quietSegTime;
QuietMap('mPFC_L') = quietSegTime;
QuietMap('V1_R') = quietSegTime;
QuietMap('LEC_R') = quietSegTime;
QuietMap('LEC_L') = quietSegTime;
allAnimalQuietMaps = containers.Map;
allAnimalQuietMaps('an080721') = QuietMap;
allAnimalQuietMaps('an110721') = QuietMap;
allAnimalQuietMaps('an130721') = QuietMap;
allAnimalQuietMaps('an140721') = QuietMap;
allAnimalQuietMaps('an150721') = QuietMap;
allAnimalQuietMaps('an180721') = QuietMap;
allAnimalQuietMaps('an200721') = QuietMap;
allAnimalQuietMaps('an220721') = QuietMap;
allAnimalQuietMaps('an250721') = QuietMap;
allAnimalQuietMaps('an270721') = QuietMap;


groupData.export_all_PSWE_metrics_to_xlsx(resultsPath);
%
% groupData.calculate_seizure_metrics();
% groupData.export_all_seiz_metrics_to_xlsx(resultsPath);
% 
% %
% groupData.calculate_global_metrics();
% groupData.export_all_global_metrics_to_xlsx(resultsPath);


% binSizeInS = 1;
% timeBeforeInS = 30;
% timeAfterInS = 30;
% calculateRatio = true;
% correlogramMode = 'PSWEvsPSWE';
% rectifyAutoCorrelOrigin = true;
% 
% 
% strPath = "L:\results\all figures material\priot3 analysis\test";%"L:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\other_metrics\simple_count_correlogram";
groupData.calculate_and_export_simple_count_correlo_all_data_all_group(timeBeforeInS, timeAfterInS, binSizeInS, true, strPath);%false, strPath);

groupData.calculate_and_export_correlogram_like_data_all_group(binSizeInS, timeBeforeInS, timeAfterInS, calculateRatio, correlogramPath, correlogramMode, rectifyAutoCorrelOrigin);
groupData.calculate_group_mean_MPF_adjacent_channels_with_without_PSWE();
groupData.calculate_adjacent_maps_all_rec(); %%
groupData.export_all_adjacent_maps_data(MPFmapPath); %%

% --------------- correlation during PSWE

minimumHighPassInHz = 1;%56;
maximumLowPassinHz = 5;%120;%45;%3;%45;
filtStepInHz = 5;%4;
minimumCorrelThresh = 0.7;
highPassValueIsFixed = false;
perSecondCorrelation = false;
useRawSignal = true;
dataPath = "L:\results\all figures material\multiFilt\1-5Hz\dur";%"L:\results\all figures material\multiFilt\dur";%dataPath = "L:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\other_metrics\correl_during_PSWE_multiple_filt";
dataPathNoPSWE = "L:\results\all figures material\multiFilt\1-5Hz\noPSWE";%"L:\results\all figures material\multiFilt\noPSWE";%"L:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\other_metrics\cr_dr_PSWE_mlt_flt_NoEv";
             
groupData.correl_signals_during_PSWE_double_chan_filt_and_export_xlsx(minimumHighPassInHz, maximumLowPassinHz, filtStepInHz,...
                 minimumCorrelThresh, highPassValueIsFixed, perSecondCorrelation, useRawSignal, 45, 55, dataPath);
             
% The calculation but while there is no PSWE
groupData.correl_signals_No_PSWE_double_chan_filt_and_export_xlsx(minimumHighPassInHz, maximumLowPassinHz, filtStepInHz,...
                minimumCorrelThresh, highPassValueIsFixed, perSecondCorrelation, useRawSignal, 45, 55, dataPathNoPSWE);
% 
% "L:\results\all figures material\priot3 analysis\paraoxon_analysis\unipolar_CF2\other_metrics\correl_during_PSWE_multiple_filt\singFilt_mnHp=1_mxLp=3_Thsh=0.7_fxHp=F_prScCor=F_rwSig=T\AverageCorrelationGlobalRes\Hp=1_Lp=3_DbChFilt=0_minThrsh=0.7\"

            
