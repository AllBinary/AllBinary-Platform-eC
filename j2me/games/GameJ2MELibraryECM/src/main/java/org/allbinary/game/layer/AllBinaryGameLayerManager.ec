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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayerManager"
import "NullUtil"
import "BasicColorFactory"
import "GameInfo"
import "SmallIntegerSingletonFactory"
import "BasicColor"
import "NullPlayerGameInputComposite"
import "PlayerGameInputCompositeInterface"
import "ItemColorFactory"
import "LayerProcessor"
import "BasicArrayList"

public class AllBinaryGameLayerManager : AllBinaryLayerManager
{
public:
   BasicColor backgroundBasicColor;
   BasicColor foregroundBasicColor;
   GameInfo gameInfo;
   JObject playerGameInputCompositeInterface;

   void jfields_AllBinaryGameLayerManager()
   {
    this.playerGameInputCompositeInterface = (NullPlayerGameInputComposite_jclinit(), NullPlayerGameInputComposite_NULL_PLAYER_GAME_INPUT_COMPOSITE);
   }
   AllBinaryGameLayerManager jinit_AllBinaryGameLayerManager_3(BasicColor backgroundBasicColor, BasicColor foregroundBasicColor, GameInfo gameInfo)
   {
      jinit_AllBinaryLayerManager_0();
      jfields_AllBinaryGameLayerManager();
      {
        ItemColorFactory itemColorFactory;
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundBasicColor = foregroundBasicColor;
        itemColorFactory = ItemColorFactory_getInstance();
        itemColorFactory.INVERT_PAINT = this.backgroundBasicColor.intValue();
        itemColorFactory.PAINT = this.foregroundBasicColor.intValue();
        this.gameInfo = gameInfo;
      }
      return this;
   }
   virtual AllBinaryLayerManager getLayerManager()
   {
        return this;
   }
   virtual void init()
   {
   }
   virtual BasicColor getBackgroundBasicColor()
   {
        return this.backgroundBasicColor;
   }
   virtual void setBackgroundBasicColor(BasicColor backgroundBasicColor)
   {
      ItemColorFactory jtemp6;
        this.backgroundBasicColor = backgroundBasicColor;
        jtemp6 = ItemColorFactory_getInstance();
        jtemp6.INVERT_PAINT = this.backgroundBasicColor.intValue();
   }
   virtual BasicColor getForegroundBasicColor()
   {
        return this.foregroundBasicColor;
   }
   virtual void setForegroundBasicColor(BasicColor foregroundBasicColor)
   {
      ItemColorFactory jtemp7;
        this.foregroundBasicColor = foregroundBasicColor;
        jtemp7 = ItemColorFactory_getInstance();
        jtemp7.PAINT = this.foregroundBasicColor.intValue();
   }
   virtual GameInfo getGameInfo()
   {
        return this.gameInfo;
   }
   virtual void setGameInfo(GameInfo gameInfo)
   {
        this.gameInfo = gameInfo;
   }
   virtual void setLayerProcessorList(BasicArrayList list)
   {
        LayerProcessor * layerProcessorInterfaceArray;
        int size;
        layerProcessorInterfaceArray = ((LayerProcessor *) JR_newArray(sizeof(LayerProcessor), list.size()));
        size = JR_len(layerProcessorInterfaceArray);
        { int index; for (index = 0; index < size; index++) {
            layerProcessorInterfaceArray[JR_index((void *)(layerProcessorInterfaceArray), index)] = ((LayerProcessor)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
        } }
        this.setLayerProcessorArray((void *)(layerProcessorInterfaceArray));
   }
   virtual void setPlayerGameInputCompositeInterface(JObject playerGameInputCompositeInterface)
   {
        this.playerGameInputCompositeInterface = playerGameInputCompositeInterface;
   }
   virtual JObject getPlayerGameInputCompositeInterface()
   {
        return this.playerGameInputCompositeInterface;
   }
};

JObject AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGER;
Integer AllBinaryGameLayerManager_ID;

void AllBinaryGameLayerManager_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
      SmallIntegerSingletonFactory jtemp5;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGER = jtemp1.NULL_OBJECT;
   jtemp5 = SmallIntegerSingletonFactory_getInstance();
    
   AllBinaryGameLayerManager_ID = jtemp5.getAt(22);
}

AllBinaryGameLayerManager AllBinaryGameLayerManager_getNullInstance()
{
      NullUtil jtemp2;
      BasicColorFactory jtemp3;
      BasicColorFactory jtemp4;
        jtemp2 = NullUtil_getInstance();
        if ((AllBinaryGameLayerManager_jclinit(), AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGER) == jtemp2.NULL_OBJECT) {
            jtemp3 = BasicColorFactory_getInstance();
            jtemp4 = BasicColorFactory_getInstance();
            AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGER = (AllBinaryGameLayerManager { }).jinit_AllBinaryGameLayerManager_3(jtemp3.BLACK, jtemp4.WHITE, (GameInfo_jclinit(), GameInfo_NONE));
        }
        return ((AllBinaryGameLayerManager)((AllBinaryGameLayerManager_jclinit(), AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGER)));
}


