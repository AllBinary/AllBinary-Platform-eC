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
// package org.allbinary.game.combat.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryGameCanvas"
import "BasicLayerProcessor"
import "CommandListener"
import "AllBinaryGameLayerManager"
import "HighScoresFactoryInterface"
import "BasicBuildGameInitializerFactory"
import "DestroyEventCircularStaticPool"
import "ProgressCanvasFactory"
import "AbeClientInformationInterface"
import "DestroyedLayerProcessor"
import "Features"
import "GameFeatureFactory"
import "DropLayerProcessor"
import "GroupLayerManagerListener"
import "DestroyedEventHandler"

public class CombatGameCanvas : AllBinaryGameCanvas
{
public:
   CombatGameCanvas jinit_CombatGameCanvas_5(JObject cmdListener, AllBinaryGameLayerManager gameLayerManager, JObject highScoresFactoryInterface, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface, bool buffered)
   {
      {
        jinit_AllBinaryGameCanvas_5(cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered);
      }
      return this;
   }
   void CombatGameCanvas_init()
   {
      DestroyEventCircularStaticPool jtemp1;
      ProgressCanvas jtemp2;
        jtemp1 = DestroyEventCircularStaticPool_getInstance();
        jtemp1.init(this);
        jtemp2 = ProgressCanvasFactory_getInstance();
        jtemp2.addNormalPortion(50, JR_lit("Destroy Events"));
   }
   virtual void initApp(JObject abeClientInformation)
   {
        this.CombatGameCanvas_init();
        AllBinaryGameCanvas::initApp(abeClientInformation);
   }
   virtual void initConfigurablePortion(int portion)
   {
      ProgressCanvas jtemp3;
        Features features;
        GameFeatureFactory gameFeatureFactory;
        DestroyedLayerProcessor_init();
        jtemp3 = ProgressCanvasFactory_getInstance();
        jtemp3.addNormalPortion(portion, JR_lit("Basic Processors"));
        features = Features_getInstance();
        gameFeatureFactory = GameFeatureFactory_getInstance();
        if (features.isFeature(gameFeatureFactory.DROPPED_ITEMS) && features.isFeature(gameFeatureFactory.DROPPED_ITEMS_FROM_DEATH)) {
            CombatGameCanvas_basicLayerProcessor = ((BasicLayerProcessor *) JR_newArray(sizeof(BasicLayerProcessor), 2));
            (CombatGameCanvas_jclinit(), CombatGameCanvas_basicLayerProcessor)[0] = DestroyedLayerProcessor_getInstance();
            (CombatGameCanvas_jclinit(), CombatGameCanvas_basicLayerProcessor)[1] = DropLayerProcessor_getInstance();
        } else {
            CombatGameCanvas_basicLayerProcessor = ((BasicLayerProcessor *) JR_newArray(sizeof(BasicLayerProcessor), 1));
            (CombatGameCanvas_jclinit(), CombatGameCanvas_basicLayerProcessor)[0] = DestroyedLayerProcessor_getInstance();
        }
   }
   virtual void processPlayingGame()
   {
      int jtemp4;
        AllBinaryGameCanvas::processPlayingGame();
        index--; jtemp4 = index;
        { int index; for (index = JR_len((CombatGameCanvas_jclinit(), CombatGameCanvas_basicLayerProcessor)); jtemp4 >= 0; ) {
            (CombatGameCanvas_jclinit(), CombatGameCanvas_basicLayerProcessor)[index].process(this.gameLayerManager);
        } }
   }
   virtual void cleanupGame()
   {
      int jtemp6;
      GroupLayerManagerListener jtemp7;
      GroupLayerManagerListener jtemp8;
      DestroyedEventHandler jtemp9;
        AllBinaryGameCanvas::cleanupGame();
        index--; jtemp6 = index;
        { int index; for (index = JR_len((CombatGameCanvas_jclinit(), CombatGameCanvas_basicLayerProcessor)); jtemp6 >= 0; ) {
            
            (CombatGameCanvas_jclinit(), CombatGameCanvas_basicLayerProcessor)[index].getList().clear();
        } }
        jtemp7 = GroupLayerManagerListener_getInstance();
        jtemp7.clear();
        jtemp8 = GroupLayerManagerListener_getInstance();
        jtemp8.log();
        jtemp9 = DestroyedEventHandler_getInstance();
        jtemp9.removeAllListeners();
        this.cleanupManager();
   }
   virtual void cleanupManager()
   {
        this.gameLayerManager.cleanup();
   }
};

BasicLayerProcessor * CombatGameCanvas_basicLayerProcessor;

void CombatGameCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CombatGameCanvas_basicLayerProcessor = ((BasicLayerProcessor *) JR_newArray(sizeof(BasicLayerProcessor), 0));
}


