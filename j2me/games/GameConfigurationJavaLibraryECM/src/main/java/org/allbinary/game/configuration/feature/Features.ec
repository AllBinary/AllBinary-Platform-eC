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
// package org.allbinary.game.configuration.feature
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "LogUtil"
import "CommonStrings"
import "BasicArrayList"
import "BasicArrayListD"
import "Feature"
import "StringMaker"
import "CommonLabels"
import "GameFeatureEventHandler"
import "GameFeatureEvent"
import "GameFeatureFactory"
import "InputFeatureFactory"
import "SensorFeatureFactory"
import "TouchFeatureFactory"
import "OperatingSystemFactory"
import "GenericOperatingSystem"
import "MainFeatureFactory"
import "PreLogUtil"

public class Features : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicArrayList list;
   BasicArrayList defaultList;

   void jfields_Features()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   Features jinit_Features_0()
   {
      jinit_JObject_0();
      jfields_Features();
      {
        this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.defaultList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.init();
      }
      return this;
   }
   virtual void addDefault(Feature gameFeature)
   {
        this.add(gameFeature);
        if (!this.defaultList.contains(gameFeature)) {
            this.defaultList.add(gameFeature);
        }
   }
   virtual void add(Feature gameFeature)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonLabels jtemp6;
      GameFeatureEventHandler jtemp7;
        if (!this.list.contains(gameFeature)) {
            jtemp6 = CommonLabels_getInstance();
            jtemp5 = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = jtemp5.append(jtemp6.START_LABEL);
            jtemp3 = jtemp4.append(gameFeature.toString());
            this.logUtil.putF(jtemp3.toString(), this, this.commonStrings.ADD);
            this.list.add(gameFeature);
            jtemp7 = GameFeatureEventHandler_getInstance();
            jtemp7.fireEvent((GameFeatureEvent { }).jinit_GameFeatureEvent_2(gameFeature, gameFeature.toString()));
        }
   }
   virtual void removeDefault(Feature gameFeature)
   {
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      CommonLabels jtemp11;
        jtemp11 = CommonLabels_getInstance();
        jtemp10 = (StringMaker { }).jinit_StringMaker_0();
        jtemp9 = jtemp10.append(jtemp11.START_LABEL);
        jtemp8 = jtemp9.append(gameFeature.toString());
        this.logUtil.putF(jtemp8.toString(), this, JR_lit("removeDefault"));
        this.remove(gameFeature);
        this.defaultList.remove(gameFeature);
   }
   virtual void remove(Feature gameFeature)
   {
      GameFeatureEventHandler jtemp12;
        if (this.list.contains(gameFeature)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.REMOVE);
            this.list.remove(gameFeature);
            jtemp12 = GameFeatureEventHandler_getInstance();
            jtemp12.fireEvent((GameFeatureEvent { }).jinit_GameFeatureEvent_2(gameFeature, gameFeature.toString()));
        }
   }
   void init()
   {
      OperatingSystemFactory jtemp13;
      MainFeatureFactory jtemp14;
      MainFeatureFactory jtemp15;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GameFeatureFactory gameFeatureFactory;
            InputFeatureFactory inputFeatureFactory;
            SensorFeatureFactory sensorFeatureFactory;
            TouchFeatureFactory touchFeatureFactory;
            GenericOperatingSystem operatingSystemInterface;
            gameFeatureFactory = GameFeatureFactory_getInstance();
            inputFeatureFactory = InputFeatureFactory_getInstance();
            sensorFeatureFactory = SensorFeatureFactory_getInstance();
            touchFeatureFactory = TouchFeatureFactory_getInstance();
            this.addDefault(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR);
            this.addDefault(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR);
            this.addDefault(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR);
            this.addDefault(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR);
            this.addDefault(inputFeatureFactory.MULTI_KEY_PRESS);
            this.addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES);
            this.addDefault(gameFeatureFactory.SCREEN_SHAKE);
            this.addDefault(gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION);
            jtemp13 = OperatingSystemFactory_getInstance();
            operatingSystemInterface = jtemp13.getOperatingSystemInstance();
            if (operatingSystemInterface.isOverScan()) {
                this.addDefault(sensorFeatureFactory.NO_ORIENTATION);
                this.addDefault(touchFeatureFactory.HIDE_SCREEN_BUTTONS);
            } else {
                this.addDefault(sensorFeatureFactory.ORIENTATION_SENSORS);
                this.addDefault(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS);
            }
            this.addDefault(touchFeatureFactory.TOUCH_ENABLED);
            jtemp14 = MainFeatureFactory_getInstance();
            this.addDefault(jtemp14.FULL_SCREEN);
            jtemp15 = MainFeatureFactory_getInstance();
            this.addDefault(jtemp15.LOAD_ONDEMAND);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual bool isDefault(Feature gameFeature)
   {
        return this.defaultList.contains(gameFeature);
   }
   virtual bool isFeature(Feature gameFeature)
   {
        return this.list.contains(gameFeature);
   }
   virtual void toggle(Feature gameFeature)
   {
        if (this.isFeature(gameFeature)) {
            this.remove(gameFeature);
        } else {
            this.add(gameFeature);
        }
   }
};

JObject Features_SINGLETON;

void Features_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   Features_SINGLETON = jtemp1.NULL_OBJECT;
}

Features Features_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((Features_jclinit(), Features_SINGLETON) == jtemp2.NULL_OBJECT) {
            Features_SINGLETON = (Features { }).jinit_Features_0();
        }
        return ((Features)((Features_jclinit(), Features_SINGLETON)));
}


