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
import "GameFeature"
import "Feature"

public class GameFeatureFactory : JObject
{
public:
   GameFeature SOUND;
   GameFeature MUSIC;
   Feature SCREEN_SHAKE;
   Feature POST_IMAGE_LOADING_MODIFICATION;
   GameFeature HEALTH_BARS;
   GameFeature DAMAGE_FLOATERS;
   GameFeature GAME_INPUT_LAYER_PROCESSOR;
   GameFeature ARTIFICIAL_INTELLEGENCE_PROCESSOR;
   GameFeature COLLIDABLE_INTERFACE_LAYER_PROCESSOR;
   GameFeature TICKABLE_LAYER_PROCESSOR;
   GameFeature CHEATING;
   GameFeature DROPPED_ITEMS;
   GameFeature DROPPED_ITEMS_FROM_DEATH;
   GameFeature TEST_DESTROYED_LAYER_PROCESSOR;
   GameFeature COLLISIONS_WITH_SOURCE;
   GameFeature COLLISIONS_FORCED_TWO_DIMENSIONAL;

   void jfields_GameFeatureFactory()
   {
    this.SOUND = (GameFeature { }).jinit_GameFeature_1(JR_lit("Sound"));
    this.MUSIC = (GameFeature { }).jinit_GameFeature_1(JR_lit("Music"));
    this.SCREEN_SHAKE = (Feature { }).jinit_Feature_1(JR_lit("Screen Shake"));
    this.POST_IMAGE_LOADING_MODIFICATION = (Feature { }).jinit_Feature_1(JR_lit("Post Image Loading Modification (Scaling, Rotation, or Other)"));
    this.HEALTH_BARS = (GameFeature { }).jinit_GameFeature_1(JR_lit("Health Bars"));
    this.DAMAGE_FLOATERS = (GameFeature { }).jinit_GameFeature_1(JR_lit("Damage Floaters"));
    this.GAME_INPUT_LAYER_PROCESSOR = (GameFeature { }).jinit_GameFeature_1(JR_lit("Game Input Layer Processor"));
    this.ARTIFICIAL_INTELLEGENCE_PROCESSOR = (GameFeature { }).jinit_GameFeature_1(JR_lit("Artificial Intelligence Layer Processor"));
    this.COLLIDABLE_INTERFACE_LAYER_PROCESSOR = (GameFeature { }).jinit_GameFeature_1(JR_lit("Collidable Interface Layer Processor"));
    this.TICKABLE_LAYER_PROCESSOR = (GameFeature { }).jinit_GameFeature_1(JR_lit("Tickable Layer Processor"));
    this.CHEATING = (GameFeature { }).jinit_GameFeature_1(JR_lit("Cheating"));
    this.DROPPED_ITEMS = (GameFeature { }).jinit_GameFeature_1(JR_lit("Drops"));
    this.DROPPED_ITEMS_FROM_DEATH = (GameFeature { }).jinit_GameFeature_1(JR_lit("Drops from Dead"));
    this.TEST_DESTROYED_LAYER_PROCESSOR = (GameFeature { }).jinit_GameFeature_1(JR_lit("Destroyed Layer Processor"));
    this.COLLISIONS_WITH_SOURCE = (GameFeature { }).jinit_GameFeature_1(JR_lit("Allow Collisions With Source"));
    this.COLLISIONS_FORCED_TWO_DIMENSIONAL = (GameFeature { }).jinit_GameFeature_1(JR_lit("Collisions Forced Two Dimensional"));
   }
   GameFeatureFactory jinit_GameFeatureFactory_0()
   {
      jinit_JObject_0();
      jfields_GameFeatureFactory();
      {
      }
      return this;
   }
};

GameFeatureFactory GameFeatureFactory_instance;

void GameFeatureFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameFeatureFactory_instance = (GameFeatureFactory { }).jinit_GameFeatureFactory_0();
}

GameFeatureFactory GameFeatureFactory_getInstance()
{
        return (GameFeatureFactory_jclinit(), GameFeatureFactory_instance);
}


