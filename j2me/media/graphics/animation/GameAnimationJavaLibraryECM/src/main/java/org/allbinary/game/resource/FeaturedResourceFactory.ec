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
// package org.allbinary.game.resource
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "CommonStrings"
import "GameFeatureControlledInterface"
import "StringMaker"
import "ResourceLoadingLevelFactory"
import "CommonSeps"
import "Features"
import "GraphicsFeatureFactory"
import "CommonLabels"
import "StringUtil"

public class FeaturedResourceFactory : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList list;
   CommonStrings commonStrings;
   JString ANIMATION_FEATURES;
   JString IMAGE_LABEL;
   JString IMAGE_GRAPHICS_ARRAY;
   JString IMAGE_GRAPHICS_ROTATION;
   JString SPRITE_QUARTER;
   JString SPRITE_FULL;
   JString IS_LOADING_LEVEL_LABEL;
   JString IS_FEATURE;
   JString GAME_FEATURE_CONTROLLED;

   void jfields_FeaturedResourceFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.commonStrings = CommonStrings_getInstance();
    this.ANIMATION_FEATURES = JR_lit("Animation Features: Vector: ");
    this.IMAGE_LABEL = JR_lit(" Image: ");
    this.IMAGE_GRAPHICS_ARRAY = JR_lit("Image Array: ");
    this.IMAGE_GRAPHICS_ROTATION = JR_lit("Image Rotate: ");
    this.SPRITE_QUARTER = JR_lit(" Sprite Quarter: ");
    this.SPRITE_FULL = JR_lit(" Sprite Full: ");
    this.IS_LOADING_LEVEL_LABEL = JR_lit(" isLoadingLevel ");
    this.IS_FEATURE = JR_lit(" isFeature: ");
    this.GAME_FEATURE_CONTROLLED = JR_lit("GameFeatureControlledInterface: ");
   }
   FeaturedResourceFactory jinit_FeaturedResourceFactory_0()
   {
      jinit_JObject_0();
      jfields_FeaturedResourceFactory();
      {
      }
      return this;
   }
   virtual void init(int level)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      ResourceLoadingLevelFactory jtemp10;
      CommonSeps jtemp11;
        int size;
        Features features;
        GraphicsFeatureFactory graphicsFeatureFactory;
        StringMaker stringBuffer;
        size = this.list.size();
        { int index; for (index = 0; index < size; index++) {
            JObject featureInterface;
            bool isLoadingLevel;
            bool isFeature;
            featureInterface = ((JObject)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
            isLoadingLevel = ((bool (*)(void *, int))JR_method(featureInterface, "isLoadingLevel"))(featureInterface, level);
            isFeature = ((bool (*)(void *))JR_method(featureInterface, "isFeature"))(featureInterface);
            jtemp9 = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = jtemp9.append(this.GAME_FEATURE_CONTROLLED);
            jtemp10 = ResourceLoadingLevelFactory_getInstance();
            jtemp7 = jtemp8.append(((JString)((void * (*)(void *))JR_method(featureInterface, "toString"))(featureInterface)));
            jtemp11 = CommonSeps_getInstance();
            jtemp6 = jtemp7.append(this.IS_LOADING_LEVEL_LABEL);
            jtemp5 = jtemp6.append(jtemp10.getLevelString(level));
            jtemp4 = jtemp5.append(jtemp11.COLON_SEP);
            jtemp3 = jtemp4.appendboolean(isLoadingLevel);
            jtemp2 = jtemp3.append(this.IS_FEATURE);
            jtemp1 = jtemp2.appendboolean(isFeature);
            this.logUtil.putF(jtemp1.toString(), this, this.commonStrings.INIT);
            if (isLoadingLevel && isFeature) {
                ((void (*)(void *, int))JR_method(featureInterface, "init"))(featureInterface, level);
            }
        } }
        features = Features_getInstance();
        graphicsFeatureFactory = GraphicsFeatureFactory_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.ANIMATION_FEATURES);
        stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.VECTOR_GRAPHICS));
        stringBuffer.append(this.IMAGE_LABEL);
        stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS));
        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.INIT);
        if (features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS)) {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(this.IMAGE_GRAPHICS_ARRAY);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS));
            stringBuffer.append(this.IMAGE_GRAPHICS_ROTATION);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS));
            stringBuffer.append(this.SPRITE_QUARTER);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS));
            stringBuffer.append(this.SPRITE_FULL);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS));
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.INIT);
        }
   }
   virtual void clear()
   {
        this.list.clear();
   }
   virtual void add(JObject featureInterface)
   {
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      CommonLabels jtemp15;
      StringUtil jtemp16;
        jtemp15 = CommonLabels_getInstance();
        jtemp16 = StringUtil_getInstance();
        jtemp14 = (StringMaker { }).jinit_StringMaker_0();
        jtemp13 = jtemp14.append(jtemp15.START_LABEL);
        jtemp12 = jtemp13.append(jtemp16.toString1(featureInterface));
        this.logUtil.putF(jtemp12.toString(), this, this.commonStrings.ADD);
        this.list.add(featureInterface);
   }
   virtual BasicArrayList getList()
   {
        return this.list;
   }
};


void FeaturedResourceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


