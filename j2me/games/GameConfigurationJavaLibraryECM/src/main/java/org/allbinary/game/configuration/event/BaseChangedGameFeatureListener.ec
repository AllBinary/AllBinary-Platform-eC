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
// package org.allbinary.game.configuration.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameFeatureListenerInterface"
import "LogUtil"
import "GameFeatureUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "ForcedLogUtil"
import "CommonStrings"
import "AllBinaryEventObject"
import "StringMaker"
import "GameFeatureEvent"
import "Feature"
import "StringUtil"
import "Features"

public class BaseChangedGameFeatureListener : JObject
{
public:
   LogUtil logUtil;
   GameFeatureUtil gameFeatureUtil;
   BasicArrayList list;
   bool changed;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameFeatureListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_BaseChangedGameFeatureListener()
   {
    this.logUtil = LogUtil_getInstance();
    this.gameFeatureUtil = GameFeatureUtil_getInstance();
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.changed = true;
   }

   BaseChangedGameFeatureListener jinit_BaseChangedGameFeatureListener_0()
   {
      jinit_JObject_0();
      jfields_BaseChangedGameFeatureListener();
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      CommonStrings jtemp1;
        jtemp1 = CommonStrings_getInstance();
        ForcedLogUtil_log(jtemp1.NOT_IMPLEMENTED, this);
   }
   virtual void onGameFeatureChange(GameFeatureEvent gameFeatureEvent)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        jtemp4 = (StringMaker { }).jinit_StringMaker_0();
        jtemp3 = jtemp4.append(this.gameFeatureUtil.GAME_FEATURE_CHANGED);
        jtemp2 = jtemp3.append(gameFeatureEvent.getWhatChanged());
        this.logUtil.putF(jtemp2.toString(), this, this.gameFeatureUtil.ON_GAME_FEATURE_CHANGE);
        this.list.add(gameFeatureEvent.getGameOption());
        this.setChanged(true);
   }
   virtual void add(Feature gameFeature)
   {
        this.list.add(gameFeature);
   }
   virtual void remove(Feature gameFeature)
   {
        this.list.remove(gameFeature);
   }
   virtual void setChanged(bool initialized)
   {
        this.changed = initialized;
        if (!this.isChanged()) {
            this.list.clear();
        }
   }
   virtual bool isChangedFeature(Feature gameFeature)
   {
      StringUtil jtemp5;
      Features jtemp6;
        bool isChanged;
        StringMaker stringBuffer;
        isChanged = this.list.contains(gameFeature);
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("GameFeature: "));
        jtemp5 = StringUtil_getInstance();
        stringBuffer.append(jtemp5.toString1(gameFeature));
        stringBuffer.append(JR_lit(" isFeature: "));
        jtemp6 = Features_getInstance();
        stringBuffer.appendboolean(jtemp6.isFeature(gameFeature));
        stringBuffer.append(JR_lit(" isChanged: "));
        stringBuffer.appendboolean(isChanged);
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("isChanged"));
        return isChanged;
   }
   virtual bool isChanged()
   {
        return this.changed;
   }
};


void BaseChangedGameFeatureListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


