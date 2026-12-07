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
import "GameInitializationInterface"
import "ResourceInitialization"
import "ChangedGameFeatureListener"
import "InputFeatureFactory"
import "PlatformInputMappingFactory"
import "ProgressCanvasFactory"
import "AbeClientInformationInterface"
import "ResourceLoadingLevelFactory"
import "GameKeyEventFactory"
import "ProgressCanvas"
import "BasicTouchInputFactory"
import "CancelTouchButtonInputFactory"
import "CompleteMotionGestureInputToGameMotionGestureInput"
import "GameFeatureImageCacheFactory"
import "CommandListener"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "GameConfigurationCentral"
import "MainFeatureFactory"
import "FeaturedResourceRelativeRelationshipFactory"

public class BaseGameInitialization : JObject
{
public:
   ResourceInitialization * resourceInitializationArray;
   int portion;
   bool initialized;
   int EARLY_RESOURCES;
   int GAME_RESOURCES;
   int EARLY_CHANGABLE_RESOURCES;
   int GAME_CHANGABLE_RESOURCES;
   bool gameInitialized;
   bool allLoaded;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameInitializationInterface") || JObject::jimplements(jname);
   }

   void jfields_BaseGameInitialization()
   {
    this.EARLY_RESOURCES = 0;
    this.GAME_RESOURCES = 1;
    this.EARLY_CHANGABLE_RESOURCES = 2;
    this.GAME_CHANGABLE_RESOURCES = 3;
   }
   BaseGameInitialization jinit_BaseGameInitialization_2(ResourceInitialization * resourceInitializationArray, int portion)
   {
      jinit_JObject_0();
      jfields_BaseGameInitialization();
      {
        this.resourceInitializationArray = resourceInitializationArray;
        this.portion = portion;
      }
      return this;
   }
   virtual void initKey(int portion)
   {
   }
   virtual void initKeyMapping(JObject abeClientInformation, int portion)
   {
      ChangedGameFeatureListener jtemp1;
      InputFeatureFactory jtemp2;
      PersistentInputMapping jtemp3;
      PlatformInputMappingFactory jtemp4;
      ProgressCanvas jtemp5;
      ChangedGameFeatureListener jtemp6;
      InputFeatureFactory jtemp7;
        jtemp2 = InputFeatureFactory_getInstance();
        jtemp1 = ChangedGameFeatureListener_getInstance();
        if (jtemp1.isChangedFeature(jtemp2.INPUT_MAPPING)) {
            jtemp4 = PlatformInputMappingFactory_getInstance();
            jtemp3 = jtemp4.getPersistentInputMappingInstance();
            jtemp3.init(abeClientInformation);
            jtemp5 = ProgressCanvasFactory_getInstance();
            jtemp5.addNormalPortion(50, JR_lit("Game Keys"));
            jtemp7 = InputFeatureFactory_getInstance();
            jtemp6 = ChangedGameFeatureListener_getInstance();
            jtemp6.remove(jtemp7.INPUT_MAPPING);
        }
   }
   virtual void init(JObject abeClientInformation, JObject commandListener, int level)
   {
      GameKeyEventFactory jtemp8;
      BasicTouchInputFactory jtemp9;
      PersistentInputMapping jtemp10;
      PlatformInputMappingFactory jtemp11;
      CompleteMotionGestureInputToGameMotionGestureInput jtemp12;
        ResourceLoadingLevelFactory resourceLoadingLevelFactory;
        resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
        if (!this.isInitialized() && (level == resourceLoadingLevelFactory.LOAD_ALL.getLevel() || level == resourceLoadingLevelFactory.LOAD_EARLY.getLevel())) {
            int localPortion;
            ProgressCanvas progressCanvas;
            localPortion = 40;
            if (level == resourceLoadingLevelFactory.LOAD_EARLY.getLevel()) {
                localPortion = 8;
            }
            this.setInitialized(true);
            this.initKey(this.getPortion());
            this.initKeyMapping(abeClientInformation, this.getPortion());
            jtemp8 = GameKeyEventFactory_getInstance();
            jtemp8.init();
            progressCanvas = ProgressCanvasFactory_getInstance();
            progressCanvas.addNormalPortion(localPortion, JR_lit("Game Key Events"));
            jtemp11 = PlatformInputMappingFactory_getInstance();
            jtemp10 = jtemp11.getPersistentInputMappingInstance();
            jtemp9 = BasicTouchInputFactory_getInstance();
            jtemp9.init(jtemp10.getInputMapping());
            CancelTouchButtonInputFactory_getInstance();
            progressCanvas.addNormalPortion(localPortion, JR_lit("Touch Input"));
            jtemp12 = CompleteMotionGestureInputToGameMotionGestureInput_getInstance();
            jtemp12.init();
            progressCanvas.addNormalPortion(localPortion, JR_lit("Motion Input"));
            GameFeatureImageCacheFactory_init();
            progressCanvas.addNormalPortion(localPortion, JR_lit("Image Cache"));
            this.resourceInitializationArray[this.EARLY_RESOURCES].init();
        }
   }
   virtual void resourceInitialization(int level)
   {
      BasicArrayList jtemp13;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp14;
        ResourceLoadingLevelFactory resourceLoadingLevelFactory;
        resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
        if (this.resourceAnimationChange() && level == resourceLoadingLevelFactory.LOAD_EARLY.getLevel()) {
            this.clearResources();
            this.resourceInitializationArray[this.EARLY_CHANGABLE_RESOURCES].init();
        }
        if (this.resourceAnimationChange() && level == resourceLoadingLevelFactory.LOAD_ALL.getLevel()) {
            if (this.allLoaded) {
                this.clearResources();
            }
            jtemp14 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
            jtemp13 = jtemp14.getList();
            if (jtemp13.size() == 0) {
                this.resourceInitializationArray[this.EARLY_CHANGABLE_RESOURCES].init();
            }
            this.resourceInitializationArray[this.GAME_CHANGABLE_RESOURCES].init();
            this.allLoaded = true;
        }
   }
   virtual bool resourceAnimationChange()
   {
      ChangedGameFeatureListener jtemp15;
      MainFeatureFactory jtemp16;
        ChangedGameFeatureListener changedGameFeatureListener;
        GameConfigurationCentral gameConfigurationCentral;
        changedGameFeatureListener = ChangedGameFeatureListener_getInstance();
        gameConfigurationCentral = GameConfigurationCentral_getInstance();
        if (changedGameFeatureListener.isChangedGameConfiguration(gameConfigurationCentral.SCALE)) {
            return true;
        }
        jtemp16 = MainFeatureFactory_getInstance();
        jtemp15 = ChangedGameFeatureListener_getInstance();
        if (jtemp15.isChangedFeature(jtemp16.STATIC)) {
            return true;
        }
        return false;
   }
   void clearResources()
   {
      FeaturedResourceRelativeRelationshipFactory jtemp17;
        FeaturedAnimationInterfaceFactoryInterfaceFactory featuredAnimationInterfaceFactoryInterfaceFactory;
        this.allLoaded = false;
        GameFeatureImageCacheFactory_releaseAll();
        featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        featuredAnimationInterfaceFactoryInterfaceFactory.clear();
        jtemp17 = FeaturedResourceRelativeRelationshipFactory_getInstance();
        jtemp17.clear();
   }
   virtual void setGameInitialized(bool gameInitialized)
   {
        this.gameInitialized = gameInitialized;
   }
   virtual bool isGameInitialized()
   {
        return this.gameInitialized;
   }
   virtual int getPortion()
   {
        return this.portion;
   }
   virtual void setInitialized(bool initialized)
   {
        this.initialized = initialized;
   }
   virtual bool isInitialized()
   {
        return this.initialized;
   }
};

BaseGameInitialization BaseGameInitialization_NULL_BASE_GAME_INITIALIZATION;

void BaseGameInitialization_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BaseGameInitialization_NULL_BASE_GAME_INITIALIZATION = (BaseGameInitialization { }).jinit_BaseGameInitialization_2(((ResourceInitialization *) JR_newArray(sizeof(ResourceInitialization), 0)), 0);
}


