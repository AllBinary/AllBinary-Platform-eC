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
// package org.allbinary.game.layer.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OnDemandResourcesFactory"
import "GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory"
import "BaseResourceAnimationInterfaceFactoryInterfaceFactory"
import "ResourceLoadingLevelFactory"
import "Features"
import "MainFeatureFactory"
import "LayerPlacementInterfaceBasicArrayListFactoryInterface"
import "ImageCache"
import "OnDemandResources"
import "CommonStrings"
import "PreLogUtil"
import "StringMaker"

public class OnDemandLoader : JObject
{
public:
   OnDemandResourcesFactory onDemandResourcesFactory;
   JObject gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
   BaseResourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory;
   OnDemandLoader jinit_OnDemandLoader_3(OnDemandResourcesFactory onDemandResourcesFactory, JObject gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, BaseResourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory)
   {
      jinit_JObject_0();
      {
        this.onDemandResourcesFactory = onDemandResourcesFactory;
        this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
        this.resourceAnimationInterfaceFactoryInterfaceFactory = resourceAnimationInterfaceFactoryInterfaceFactory;
      }
      return this;
   }
   virtual void init(ImageCache imageCache, int level, JString loadingString)
   {
      Features jtemp1;
      MainFeatureFactory jtemp2;
        ResourceLoadingLevelFactory resourceLoadingLevelFactory;
        resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
        jtemp2 = MainFeatureFactory_getInstance();
        jtemp1 = Features_getInstance();
        if (jtemp1.isFeature(jtemp2.LOAD_ALL)) {
            if (this.resourceAnimationInterfaceFactoryInterfaceFactory.isInitialized()) {
                return;
            }
            this.initAll(imageCache, loadingString);
        } else if (level != resourceLoadingLevelFactory.LOAD_ALL.getLevel()) {
            JObject layerPlacementInterfaceBasicArrayListFactoryInterface;
            layerPlacementInterfaceBasicArrayListFactoryInterface = ((JObject)((void * (*)(void *, int))JR_method(this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, "getInstance1"))(this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, level));
            this.initLevel(layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString);
        }
   }
   void initAll(ImageCache imageCache, JString loadingString)
   {
      int jtemp3;
        int index;
        int portion;
        OnDemandResources onDemandResources;
        index = 0;
        portion = 120;
        onDemandResources = null;
        onDemandIndex--; jtemp3 = onDemandIndex;
        { int onDemandIndex; for (onDemandIndex = this.onDemandResourcesFactory.size(); jtemp3 >= 0; ) {
            onDemandResources = this.onDemandResourcesFactory.remove(onDemandIndex);
            if (onDemandResources != (OnDemandResources_jclinit(), OnDemandResources_NULL_ON_DEMAND_RESOURCES)) {
                index = onDemandResources.initAt(imageCache, this.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index);
            }
        } }
   }
   void initLevel(JObject layerPlacementInterfaceBasicArrayListFactoryInterface, ImageCache imageCache, int level, JString loadingString)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      int jtemp7;
        CommonStrings commonStrings;
        int portion;
        int index;
        int * onDemandArray;
        OnDemandResources onDemandResources;
        commonStrings = CommonStrings_getInstance();
        portion = 120;
        index = 0;
        onDemandArray = ((int *)((void * (*)(void *))JR_method(layerPlacementInterfaceBasicArrayListFactoryInterface, "getOnDemandResources"))(layerPlacementInterfaceBasicArrayListFactoryInterface));
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(commonStrings.START);
        jtemp4 = jtemp5.appendint(JR_len(onDemandArray));
        PreLogUtil_put(jtemp4.toString(), this, JR_lit("initLevel"));
        onDemandResources = null;
        onDemandIndex--; jtemp7 = onDemandIndex;
        { int onDemandIndex; for (onDemandIndex = JR_len(onDemandArray); jtemp7 >= 0; ) {
            onDemandResources = this.onDemandResourcesFactory.remove(onDemandArray[onDemandIndex]);
            if (onDemandResources != (OnDemandResources_jclinit(), OnDemandResources_NULL_ON_DEMAND_RESOURCES)) {
                index = onDemandResources.initAt(imageCache, this.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index);
            }
        } }
   }
};


void OnDemandLoader_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


