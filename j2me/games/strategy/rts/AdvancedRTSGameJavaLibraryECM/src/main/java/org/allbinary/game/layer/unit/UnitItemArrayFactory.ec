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
// package org.allbinary.game.layer.unit
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ItemArraySingletonFactoryInterface"
import "CommonSeps"
import "BasicColorFactory"
import "BasicColor"
import "CustomItemUtil"
import "ABCustomItem"
import "BasicGameResources"
import "FlagGameResources"
import "LayerInterfaceFactoryInterface"
import "GameFeatureImageCacheFactory"
import "ImageCache"
import "IMAGE_CACHE"
import "Image"
import "LayerInterfaceFactoryImageItem"
import "LcduiImageItem"
import "Animation"
import "RTSLayerTextAnimation"
import "RTSGameStrings"

public class UnitItemArrayFactory : JObject
{
public:
   CommonSeps commonSeps;
   BasicColor basicColor;
   BasicGameResources * resources;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ItemArraySingletonFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_UnitItemArrayFactory()
   {
      BasicColorFactory jtemp1;
    this.commonSeps = CommonSeps_getInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.basicColor = jtemp1.WHITE;
   }
   UnitItemArrayFactory jinit_UnitItemArrayFactory_1(BasicGameResources * resources)
   {
      jinit_JObject_0();
      jfields_UnitItemArrayFactory();
      {
        this.resources = resources;
      }
      return this;
   }
   virtual ABCustomItem createFlagItem(FlagGameResources flagResources, JObject layerInterfaceFactoryInterface)
   {
        JString name;
        int index;
        name = flagResources.NAME;
        index = name.indexOf_1(this.commonSeps.SPACE);
        if (index >= 0) {
            name = name.substring_1(index);
        }
        return this.createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface);
   }
   virtual ABCustomItem createNamedFlagItem(FlagGameResources flagResources, JString name, JObject layerInterfaceFactoryInterface)
   {
      RTSGameStrings jtemp3;
        ImageCache IMAGE_CACHE;
        Image image;
        ABCustomItem item;
        IMAGE_CACHE = GameFeatureImageCacheFactory_getInstance();
        image = IMAGE_CACHE.getWithKey(flagResources.RESOURCE_ICON);
        jtemp3 = RTSGameStrings_getInstance();
        item = (LayerInterfaceFactoryImageItem { }).jinit_LayerInterfaceFactoryImageItem_7(name, image, (LcduiImageItem_jclinit(), LcduiImageItem_LAYOUT_DEFAULT), flagResources.NAME, this.basicColor, (void *)(((Animation *) JR_arrayOfRef(1, (RTSLayerTextAnimation { }).jinit_RTSLayerTextAnimation_2(jtemp3.DRAGGABLE, image)))), layerInterfaceFactoryInterface);
        return item;
   }
   virtual ABCustomItem * getItems()
   {
        return (UnitItemArrayFactory_jclinit(), UnitItemArrayFactory_ITEMS);
   }
   virtual BasicGameResources * getResources()
   {
        return this.resources;
   }
   virtual int indexOf(BasicGameResources basicGameResources)
   {
        { int index; for (index = JR_len(this.resources) - 1; index >= 0; index--) {
            if (this.resources[JR_index((void *)(this.resources), index)] == basicGameResources) {
                return index;
            }
        } }
        return -1;
   }
};

ABCustomItem * UnitItemArrayFactory_ITEMS;

void UnitItemArrayFactory_jclinit()
{
   static bool jdone = false;
      CustomItemUtil jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp2 = CustomItemUtil_getInstance();
    
   UnitItemArrayFactory_ITEMS = jtemp2.CUSTOM_ITEM_ARRAY;
}


