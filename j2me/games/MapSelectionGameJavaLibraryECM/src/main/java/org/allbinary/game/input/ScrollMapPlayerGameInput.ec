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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PlayerGameInput"
import "GameInputProcessor"
import "InputFactory"
import "BasicArrayList"
import "Features"
import "InputFeatureFactory"
import "BasicGeographicMap"
import "BasicArrayListD"
import "ScrollMapEvent"
import "AllBinaryTiledLayer"
import "ScrollMapEventHandler"
import "DisplayInfoSingleton"
import "Graphics"
import "Canvas"
import "ScrollMapUpGameInputProcessor"
import "ScrollMapDownGameInputProcessor"
import "ScrollMapRightGameInputProcessor"
import "ScrollMapLeftGameInputProcessor"
import "GameInputProcessorUtil"
import "AllBinaryGameLayerManager"
import "GameKeyEvent"
import "AllBinaryLayerManager"

public class ScrollMapPlayerGameInput : PlayerGameInput
{
public:
   GameInputProcessor * inputProcessorArray;
   int border;
   BasicArrayList inputList;
   bool isSingleKeyProcessing;
   BasicGeographicMap geographicMapInterface;
   int maxBottom;
   int maxRight;
   ScrollMapEvent scrollMapEvent;

   void jfields_ScrollMapPlayerGameInput()
   {
      InputFactory jtemp1;
      Features jtemp2;
      InputFeatureFactory jtemp3;
      Features jtemp4;
      InputFeatureFactory jtemp5;
    jtemp1 = InputFactory_getInstance();
    this.inputProcessorArray = ((GameInputProcessor *) JR_newArray(sizeof(GameInputProcessor), jtemp1.MAX));
    this.border = 150;
    jtemp3 = InputFeatureFactory_getInstance();
    jtemp5 = InputFeatureFactory_getInstance();
    jtemp2 = Features_getInstance();
    jtemp4 = Features_getInstance();
    this.isSingleKeyProcessing = jtemp2.isFeature(jtemp3.SINGLE_KEY_REPEAT_PRESS) || jtemp4.isFeature(jtemp5.SINGLE_KEY_PRESS);
    this.scrollMapEvent = (ScrollMapEvent { }).jinit_ScrollMapEvent_1(this);
   }
   ScrollMapPlayerGameInput jinit_ScrollMapPlayerGameInput_3(BasicGeographicMap geographicMapInterface, BasicArrayList list, int playerInputId)
   {
      {
        jinit_PlayerGameInput_3(list, (BasicArrayListD { }).jinit_BasicArrayListD_0(), playerInputId);
        jfields_ScrollMapPlayerGameInput();
        this.initInputProcessors();
        this.geographicMapInterface = geographicMapInterface;
        this.inputList = list;
        this.init();
      }
      return this;
   }
   void move(int dx, int dy)
   {
      ScrollMapEventHandler jtemp6;
        AllBinaryTiledLayer terrainTiledLayer;
        terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        terrainTiledLayer.moveDXY(-dx, -dy);
        this.scrollMapEvent.setDxDy(-dx, -dy);
        jtemp6 = ScrollMapEventHandler_getInstance();
        jtemp6.fireEvent(this.scrollMapEvent);
   }
   virtual void init()
   {
        this.maxBottom = this.getSpecialHeight();
        this.maxRight = this.getSpecialWidth();
   }
   virtual void scrollMiddleX()
   {
        AllBinaryTiledLayer terrainTiledLayer;
        DisplayInfoSingleton displayInfo;
        terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        displayInfo = DisplayInfoSingleton_getInstance();
        this.move(-terrainTiledLayer.getXP(), 0);
        if (terrainTiledLayer.getWidth() < displayInfo.getLastWidth()) {
            int diffX;
            diffX = ((displayInfo.getLastWidth() - terrainTiledLayer.getWidth()) >> 1);
            this.move(-diffX, 0);
        } else {
            int diffX;
            diffX = ((terrainTiledLayer.getWidth() - displayInfo.getLastWidth()) >> 1);
            this.move(diffX, 0);
        }
   }
   virtual void scrollY(int anchor)
   {
        AllBinaryTiledLayer terrainTiledLayer;
        DisplayInfoSingleton displayInfo;
        terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        displayInfo = DisplayInfoSingleton_getInstance();
        if (anchor == (Graphics_jclinit(), Graphics_TOP)) {
            this.logUtil.putF(JR_lit("Top"), this, JR_lit("scrollY"));
        } else if (anchor == (Graphics_jclinit(), Graphics_BOTTOM)) {
            int diffY;
            this.logUtil.putF(JR_lit("Bottom"), this, JR_lit("scrollY"));
            diffY = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight());
            this.move(0, diffY);
        } else if (anchor == (Graphics_jclinit(), Graphics_VCENTER)) {
            int diffY;
            this.logUtil.putF(JR_lit("Center"), this, JR_lit("scrollY"));
            diffY = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight()) / 2;
            this.move(0, diffY);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Such Anchor Supported")));
        }
   }
   virtual void up()
   {
      AllBinaryTiledLayer jtemp7;
        int y;
        jtemp7 = this.geographicMapInterface.getAllBinaryTiledLayer();
        y = jtemp7.getYP() - 10;
        if (this.keepOnMapMinY(y)) {
            this.move(0, -10);
        }
   }
   virtual void down()
   {
      AllBinaryTiledLayer jtemp8;
        int y;
        jtemp8 = this.geographicMapInterface.getAllBinaryTiledLayer();
        y = -jtemp8.getYP() + 10;
        if (this.keepOnMapMaxY(y)) {
            this.move(0, 10);
        }
   }
   virtual void right()
   {
      AllBinaryTiledLayer jtemp9;
        int x;
        jtemp9 = this.geographicMapInterface.getAllBinaryTiledLayer();
        x = jtemp9.getYP() + 10;
        if (this.keepOnMapMinX(x)) {
            this.move(10, 0);
        }
   }
   virtual void left()
   {
      AllBinaryTiledLayer jtemp10;
        int x;
        jtemp10 = this.geographicMapInterface.getAllBinaryTiledLayer();
        x = -jtemp10.getYP() - 10;
        if (this.keepOnMapMaxX(x)) {
            this.move(-10, 0);
        }
   }
   virtual void initInputProcessors()
   {
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_UP))] = (ScrollMapUpGameInputProcessor { }).jinit_ScrollMapUpGameInputProcessor_1(this);
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_DOWN))] = (ScrollMapDownGameInputProcessor { }).jinit_ScrollMapDownGameInputProcessor_1(this);
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM9))] = (ScrollMapRightGameInputProcessor { }).jinit_ScrollMapRightGameInputProcessor_1(this);
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM7))] = (ScrollMapLeftGameInputProcessor { }).jinit_ScrollMapLeftGameInputProcessor_1(this);
        GameInputProcessorUtil_init((void *)(this.inputProcessorArray));
   }
   virtual void processInputKey(int key)
   {
      GameInputProcessor jtemp11;
        jtemp11 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), key)];
        jtemp11.processEvent(AllBinaryGameLayerManager_getNullInstance(), (GameKeyEvent_jclinit(), GameKeyEvent_NONE));
   }
   virtual void processInput(AllBinaryLayerManager layerManager)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int size;
            int key;
            size = this.inputList.size();
            key = 0;
            { int index; for (index = 0; index < size; index++) {
                GameKeyEvent gameKeyEvent;
                gameKeyEvent = ((GameKeyEvent)(this.inputList.get_(index)));
                key = gameKeyEvent.getKey();
                this.processInputKey(key);
            } }
            if (this.isSingleKeyProcessing) {
                this.clear();
            } else {
                this.update();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   int getSpecialHeight()
   {
        AllBinaryTiledLayer terrainTiledLayer;
        DisplayInfoSingleton displayInfo;
        terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        displayInfo = DisplayInfoSingleton_getInstance();
        if (terrainTiledLayer.getHeight() > displayInfo.getLastHeight()) {
            return terrainTiledLayer.getHeight() - displayInfo.getLastHeight();
        } else {
            return displayInfo.getLastHeight() - terrainTiledLayer.getHeight() + terrainTiledLayer.getCellHeight();
        }
   }
   int getSpecialWidth()
   {
        AllBinaryTiledLayer terrainTiledLayer;
        DisplayInfoSingleton displayInfo;
        terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        displayInfo = DisplayInfoSingleton_getInstance();
        if (terrainTiledLayer.getWidth() > displayInfo.getLastWidth()) {
            return terrainTiledLayer.getWidth() - displayInfo.getLastWidth();
        } else {
            return displayInfo.getLastWidth() - terrainTiledLayer.getWidth() + terrainTiledLayer.getCellWidth();
        }
   }
   virtual bool keepOnMapMaxY(int newY)
   {
      AllBinaryTiledLayer jtemp12;
        int y;
        jtemp12 = this.geographicMapInterface.getAllBinaryTiledLayer();
        y = jtemp12.getYP();
        if (y > this.maxBottom + this.border) {
            return false;
        } else {
            return true;
        }
   }
   virtual bool keepOnMapMinY(int newY)
   {
      AllBinaryTiledLayer jtemp13;
        int y;
        jtemp13 = this.geographicMapInterface.getAllBinaryTiledLayer();
        y = jtemp13.getYP();
        if (y < -this.border) {
            return false;
        } else {
            return true;
        }
   }
   virtual bool keepOnMapMaxX(int newX)
   {
      AllBinaryTiledLayer jtemp14;
        int x;
        jtemp14 = this.geographicMapInterface.getAllBinaryTiledLayer();
        x = jtemp14.getXP();
        if (x < -this.maxRight - this.border) {
            return false;
        } else {
            return true;
        }
   }
   virtual bool keepOnMapMinX(int newX)
   {
      AllBinaryTiledLayer jtemp15;
        int x;
        jtemp15 = this.geographicMapInterface.getAllBinaryTiledLayer();
        x = jtemp15.getXP();
        if (x > this.border) {
            return false;
        } else {
            return true;
        }
   }
};


void ScrollMapPlayerGameInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


