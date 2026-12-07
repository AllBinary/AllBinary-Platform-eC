/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Init"
import "OrientationData"
import "GameFeatureChoiceGroups"
import "BasicArrayList"
import "InGameFeatureChoiceGroups"
import "Features"
import "TouchFeatureFactory"
import "BasicArrayListD"
import "SensorFeatureFactory"

public class InGameFeatures : Init
{
public:

   InGameFeatures jinit_InGameFeatures_0()
   {
      jinit_Init_0();
      return this;
   }
   virtual void init()
   {
      ABHashtable jtemp1;
      GameFeatureChoiceGroups jtemp2;
      ABHashtable jtemp3;
      TouchFeatureFactory jtemp4;
      TouchFeatureFactory jtemp5;
      TouchFeatureFactory jtemp6;
        JString LABEL;
        OrientationData orientationData;
        BasicArrayList exclusiveOrientationSensorVector;
        InGameFeatureChoiceGroups inGameFeatureChoiceGroups;
        Features features;
        LABEL = JR_lit("Screen Buttons");
        orientationData = OrientationData_getInstance();
        jtemp2 = GameFeatureChoiceGroups_getExclusiveInstance();
        jtemp1 = jtemp2.get_();
        exclusiveOrientationSensorVector = ((BasicArrayList)(jtemp1.get_(((JObject)(orientationData.ORIENTATION_SENSOR_INPUT)))));
        inGameFeatureChoiceGroups = InGameFeatureChoiceGroups_getExclusiveInstance();
        if (exclusiveOrientationSensorVector != null) {
            JObject inGameExclusiveOrientationSensorVectorCanBeNull;
            jtemp3 = inGameFeatureChoiceGroups.get_();
            inGameExclusiveOrientationSensorVectorCanBeNull = jtemp3.get_(((JObject)(orientationData.ORIENTATION_SENSOR_INPUT)));
            if (inGameExclusiveOrientationSensorVectorCanBeNull == null) {
                this.addToInGameMenu();
            } else {
                BasicArrayList inGameExclusiveOrientationSensorVector;
                inGameExclusiveOrientationSensorVector = ((BasicArrayList)(inGameExclusiveOrientationSensorVectorCanBeNull));
                if (inGameExclusiveOrientationSensorVector.size() == 0) {
                    this.addToInGameMenu();
                }
            }
        }
        features = Features_getInstance();
        jtemp4 = TouchFeatureFactory_getInstance();
        jtemp5 = TouchFeatureFactory_getInstance();
        jtemp6 = TouchFeatureFactory_getInstance();
        if (features.isFeature(jtemp4.SHOW_SCREEN_BUTTONS) || features.isFeature(jtemp5.AUTO_HIDE_SHOW_SCREEN_BUTTONS) || features.isFeature(jtemp6.HIDE_SCREEN_BUTTONS)) {
            BasicArrayList exclusiveScreenButtonsVector;
            TouchFeatureFactory touchFeatureFactory;
            exclusiveScreenButtonsVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            touchFeatureFactory = TouchFeatureFactory_getInstance();
            exclusiveScreenButtonsVector.add(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS);
            exclusiveScreenButtonsVector.add(touchFeatureFactory.SHOW_SCREEN_BUTTONS);
            exclusiveScreenButtonsVector.add(touchFeatureFactory.HIDE_SCREEN_BUTTONS);
            inGameFeatureChoiceGroups.add(LABEL, exclusiveScreenButtonsVector);
        }
   }
   void addToInGameMenu()
   {
      SensorFeatureFactory jtemp7;
      SensorFeatureFactory jtemp8;
      InGameFeatureChoiceGroups jtemp9;
        OrientationData orientationData;
        BasicArrayList inGameExclusiveOrientationSensorVector;
        orientationData = OrientationData_getInstance();
        inGameExclusiveOrientationSensorVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp7 = SensorFeatureFactory_getInstance();
        inGameExclusiveOrientationSensorVector.add(jtemp7.ORIENTATION_SENSORS);
        jtemp8 = SensorFeatureFactory_getInstance();
        inGameExclusiveOrientationSensorVector.add(jtemp8.NO_ORIENTATION);
        jtemp9 = InGameFeatureChoiceGroups_getExclusiveInstance();
        jtemp9.add(orientationData.ORIENTATION_SENSOR_INPUT, inGameExclusiveOrientationSensorVector);
   }
   virtual bool isAny()
   {
      ABHashtable jtemp10;
      GameFeatureChoiceGroups jtemp11;
      OrientationData jtemp12;
        Features features;
        TouchFeatureFactory touchFeatureFactory;
        BasicArrayList exclusiveOrientationSensorVector;
        features = Features_getInstance();
        touchFeatureFactory = TouchFeatureFactory_getInstance();
        if (features.isFeature(touchFeatureFactory.SHOW_SCREEN_BUTTONS) || features.isFeature(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS) || features.isFeature(touchFeatureFactory.HIDE_SCREEN_BUTTONS)) {
            return true;
        }
        jtemp12 = OrientationData_getInstance();
        jtemp11 = GameFeatureChoiceGroups_getExclusiveInstance();
        jtemp10 = jtemp11.get_();
        exclusiveOrientationSensorVector = ((BasicArrayList)(jtemp10.get_(((JObject)(jtemp12.ORIENTATION_SENSOR_INPUT)))));
        if (exclusiveOrientationSensorVector != null) {
            return true;
        }
        return false;
   }
};


void InGameFeatures_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


