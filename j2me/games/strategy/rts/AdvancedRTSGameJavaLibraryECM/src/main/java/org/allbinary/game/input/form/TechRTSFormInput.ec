/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.input.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RTSFormInput"
import "AllBinaryEventObject"
import "GameNotificationEvent"
import "BasicColorFactory"
import "RTSGameStrings"
import "SmallIntegerSingletonFactory"
import "BooleanFactory"
import "Group"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryGameLayerManager"
import "CommonStrings"
import "StringMaker"
import "TechnologyRTSInterfaceImageItem"
import "RTSInterface"
import "Capital"
import "ErrorSound"
import "GameNotificationEventHandler"
import "BuildingSound"
import "TechEventHandler"
import "CollidableDestroyableDamageableLayer"
import "RTSPlayerLayerInterface"
import "AllBinaryLayerManager"
import "ABCustomItem"

public class TechRTSFormInput : RTSFormInput
{
public:
   AllBinaryEventObject EVENT;
   GameNotificationEvent noMoneyGameNotificationEvent;

   void jfields_TechRTSFormInput()
   {
    this.EVENT = (AllBinaryEventObject { }).jinit_AllBinaryEventObject_1(this);
   }
   TechRTSFormInput jinit_TechRTSFormInput_1(Group * groupInterface)
   {
      RTSGameStrings jtemp1;
      SmallIntegerSingletonFactory jtemp2;
      BooleanFactory jtemp3;
      {
        BasicColorFactory basicColorFactory;
        jinit_RTSFormInput_1((void *)(groupInterface));
        jfields_TechRTSFormInput();
        basicColorFactory = BasicColorFactory_getInstance();
        jtemp1 = RTSGameStrings_getInstance();
        jtemp2 = SmallIntegerSingletonFactory_getInstance();
        jtemp3 = BooleanFactory_getInstance();
        this.noMoneyGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp1.NO_MONEY, jtemp2.getAt(2), basicColorFactory.WHITE, jtemp3.FALSE);
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        RTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        geographicMapCompositeInterface = ((JObject)(allBinaryGameLayerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
   }
   virtual void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int itemIndex)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      GameNotificationEventHandler jtemp9;
      TechEventHandler jtemp10;
        CommonStrings commonStrings;
        StringMaker stringMaker;
        TechnologyRTSInterfaceImageItem technologyRTSInterfaceImageItem;
        JObject rtsInterface;
        RTSFormInput::process(layerManager);
        commonStrings = CommonStrings_getInstance();
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        technologyRTSInterfaceImageItem = ((TechnologyRTSInterfaceImageItem)(item));
        rtsInterface = technologyRTSInterfaceImageItem.getRtsInterface();
        jtemp5 = stringMaker.append(JR_lit("isUpgradeable: "));
        jtemp4 = jtemp5.appendboolean(((bool (*)(void *))JR_method(rtsInterface, "isUpgradeable"))(rtsInterface));
        this.logUtil.putF(jtemp4.toString(), this, commonStrings.PROCESS);
        if (((bool (*)(void *))JR_method(rtsInterface, "isUpgradeable"))(rtsInterface)) {
            int cost;
            Capital capital;
            cost = ((int (*)(void *))JR_method(rtsInterface, "getUpgradeCost"))(rtsInterface);
            capital = ((Capital)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getCapital"))(rtsPlayerLayerInterface));
            stringMaker.delete_(0, stringMaker.length());
            jtemp8 = stringMaker.appendint(cost);
            jtemp7 = jtemp8.append(JR_lit("<="));
            jtemp6 = jtemp7.appendint(capital.getTotalMoney());
            this.logUtil.putF(jtemp6.toString(), this, commonStrings.PROCESS);
            if (cost <= capital.getTotalMoney()) {
                ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, BuildingSound_getInstance());
                capital.removeMoney(cost);
                ((void (*)(void *))JR_method(rtsInterface, "upgrade"))(rtsInterface);
                technologyRTSInterfaceImageItem.update();
                jtemp10 = TechEventHandler_getInstance();
                jtemp10.fireEvent(this.EVENT);
            } else {
                ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
                if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                    jtemp9 = GameNotificationEventHandler_getInstance();
                    jtemp9.fireEvent(this.noMoneyGameNotificationEvent);
                }
            }
        }
   }
};


void TechRTSFormInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


