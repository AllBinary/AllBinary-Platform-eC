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
// package org.allbinary.game.init
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameInitializedEvent"
import "MainFeatureFactory"
import "ChangedGameFeatureListener"
import "GameInitializationInterface"
import "Features"
import "ResourceLoadingLevelFactory"
import "GameInitializedEventHandler"
import "AbeClientInformationInterface"
import "MyCanvas"
import "BasicBuildGameInitializerFactory"

public class GameInitializationUtil : JObject
{
public:
   GameInitializedEvent EVENT;

   void jfields_GameInitializationUtil()
   {
    this.EVENT = (GameInitializedEvent { }).jinit_GameInitializedEvent_1(this);
   }

   GameInitializationUtil jinit_GameInitializationUtil_0()
   {
      jinit_JObject_0();
      jfields_GameInitializationUtil();
      return this;
   }
   virtual void initDemo(JObject abeClientInformation, MyCanvas canvas, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface)
   {
      ChangedGameFeatureListener jtemp1;
      GameInitializedEventHandler jtemp2;
        MainFeatureFactory mainFeatureFactory;
        mainFeatureFactory = MainFeatureFactory_getInstance();
        jtemp1 = ChangedGameFeatureListener_getInstance();
        if (jtemp1.isChangedFeature(mainFeatureFactory.STATIC)) {
            JObject gameInitializationInterface;
            Features features;
            gameInitializationInterface = gameInitializationInterfaceFactoryInterface.getInstance();
            features = Features_getInstance();
            if (features.isFeature(mainFeatureFactory.LOAD_ALL)) {
                this.initGame(abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface);
            } else if (features.isFeature(mainFeatureFactory.LOAD_ONDEMAND)) {
                ResourceLoadingLevelFactory resourceLoadingLevelFactory;
                resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
                ((void (*)(void *, void *, void *, int))JR_method(gameInitializationInterface, "init"))(gameInitializationInterface, abeClientInformation, canvas.getCustomCommandListener(), resourceLoadingLevelFactory.LOAD_EARLY.getLevel());
                this.EVENT.setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_EARLY);
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Loading Feature Available")));
            }
            jtemp2 = GameInitializedEventHandler_getInstance();
            jtemp2.fireEvent(this.EVENT);
        }
   }
   virtual void initGame(JObject abeClientInformation, MyCanvas canvas, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface)
   {
      ChangedGameFeatureListener jtemp3;
      MainFeatureFactory jtemp4;
      GameInitializedEventHandler jtemp5;
      ChangedGameFeatureListener jtemp6;
      MainFeatureFactory jtemp7;
        jtemp4 = MainFeatureFactory_getInstance();
        jtemp3 = ChangedGameFeatureListener_getInstance();
        if (jtemp3.isChangedFeature(jtemp4.STATIC)) {
            JObject gameInitializationInterface;
            ResourceLoadingLevelFactory resourceLoadingLevelFactory;
            gameInitializationInterface = gameInitializationInterfaceFactoryInterface.getInstance();
            resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
            ((void (*)(void *, void *, void *, int))JR_method(gameInitializationInterface, "init"))(gameInitializationInterface, abeClientInformation, canvas.getCustomCommandListener(), resourceLoadingLevelFactory.LOAD_ALL.getLevel());
            this.EVENT.setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_ALL);
            jtemp5 = GameInitializedEventHandler_getInstance();
            jtemp5.fireEvent(this.EVENT);
            jtemp7 = MainFeatureFactory_getInstance();
            jtemp6 = ChangedGameFeatureListener_getInstance();
            jtemp6.remove(jtemp7.STATIC);
        }
   }
};

GameInitializationUtil GameInitializationUtil_instance;

void GameInitializationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameInitializationUtil_instance = (GameInitializationUtil { }).jinit_GameInitializationUtil_0();
}

GameInitializationUtil GameInitializationUtil_getInstance()
{
        return (GameInitializationUtil_jclinit(), GameInitializationUtil_instance);
}


