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
import "ItemStateListener"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "GameOptionsForm"
import "GameFeatureFactory"
import "GameFeature"
import "StringMaker"
import "CommonLabels"
import "GameConfigurationGauge"
import "ChoiceGroup"
import "GameFeatureUtil"
import "GameConfigurationUtil"
import "CommonStrings"
import "LcduiItem"

public class GameFeatureItemStateListener : JObject
{
public:
   LogUtil logUtil;
   GameOptionsForm gameOptionsForm;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ItemStateListener") || JObject::jimplements(jname);
   }

   void jfields_GameFeatureItemStateListener()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GameFeatureItemStateListener jinit_GameFeatureItemStateListener_1(GameOptionsForm gameOptionsForm)
   {
      jinit_JObject_0();
      jfields_GameFeatureItemStateListener();
      {
        GameFeatureFactory gameFeatureFactory;
        this.gameOptionsForm = gameOptionsForm;
        gameFeatureFactory = GameFeatureFactory_getInstance();
        GameFeatureItemStateListener_add(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR);
        GameFeatureItemStateListener_add(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR);
        GameFeatureItemStateListener_add(gameFeatureFactory.DAMAGE_FLOATERS);
        GameFeatureItemStateListener_add(gameFeatureFactory.DROPPED_ITEMS);
        GameFeatureItemStateListener_add(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR);
        GameFeatureItemStateListener_add(gameFeatureFactory.HEALTH_BARS);
        GameFeatureItemStateListener_add(gameFeatureFactory.SOUND);
        GameFeatureItemStateListener_add(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR);
      }
      return this;
   }
   virtual void itemStateChanged_1_LcduiItem(LcduiItem item)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      CommonLabels jtemp4;
      GameConfigurationUtil jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString itemLabel;
            itemLabel = item.getLabel_0();
            jtemp4 = CommonLabels_getInstance();
            jtemp3 = (StringMaker { }).jinit_StringMaker_0();
            jtemp2 = jtemp3.append(jtemp4.ITEM_LABEL);
            jtemp1 = jtemp2.append(itemLabel);
            this.logUtil.putF(jtemp1.toString(), this, JR_lit("itemStateChanged"));
            if (JR_isA(item, class(GameConfigurationGauge))) {
                jtemp5 = GameConfigurationUtil_getInstance();
                jtemp5.change(this.gameOptionsForm, ((GameConfigurationGauge)(item)));
            } else if (JR_isA(item, class(ChoiceGroup))) {
                GameFeatureUtil gameFeatureUtil;
                gameFeatureUtil = GameFeatureUtil_getInstance();
                if (gameFeatureUtil.isExclusive(itemLabel)) {
                    gameFeatureUtil.updateExclusiveForChoiceGroup(((ChoiceGroup)(item)));
                } else {
                    gameFeatureUtil.updateMultiple(((ChoiceGroup)(item)));
                }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("itemStateChanged"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

BasicArrayList GameFeatureItemStateListener_toggleList;

void GameFeatureItemStateListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameFeatureItemStateListener_toggleList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
}

void GameFeatureItemStateListener_add(GameFeature gameFeature)
{
        if (!(GameFeatureItemStateListener_jclinit(), GameFeatureItemStateListener_toggleList).contains(gameFeature)) {
            (GameFeatureItemStateListener_jclinit(), GameFeatureItemStateListener_toggleList).add(gameFeature);
        }
}


