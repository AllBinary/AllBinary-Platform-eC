/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
import "AllBinaryGameCanvas"
import "BasicArrayListD"
import "ScrollMapPlayerGameInput"
import "SelectedRTSLayersPlayerGameInput"
import "RTSLayerInfoPaintable"
import "RTSPlayerLayerInterface"
import "LayerPositionFinderInterface"
import "NullRTSFormInputFactory"
import "RTSFormInput"
import "NullRTSLayer"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "SelectRTSLayerVisitorFactoryInterface"
import "AllBinaryGameLayerManager"
import "DisplayChangeEvent"
import "Canvas"
import "RTSPlayerLeftGameInputProcessor"
import "RTSPlayerRightGameInputProcessor"
import "RTSPlayerFireGameInputProcessor"
import "GameInputProcessorUtil"
import "GameKeyEvent"
import "AllBinaryLayerManager"
import "GPoint"
import "AllBinaryTiledLayer"
import "GeographicMapCellPosition"
import "SimpleGeographicMapCellPositionFactory"
import "CommonLabels"
import "StringMaker"
import "SecondaryPlayerQueueFactory"
import "SelectSound"
import "AllBinaryLayer"
import "CollidableDestroyableDamageableLayer"
import "MotionGestureEvent"
import "BasicColorFactory"
import "RTSLayer"
import "Graphics"
import "StringUtil"

public class RTSPlayerGameInput : PlayerGameInput
{
public:
   GameInputProcessor * inputProcessorArray;
   GameInputProcessor * removeInputProcessorArray;
   BasicArrayList inputList;
   bool isSingleKeyProcessing;
   AllBinaryGameCanvas gameCanvas;
   BasicArrayList motionGestureInputList;
   ScrollMapPlayerGameInput scrollPlayerGameInput;
   SelectedRTSLayersPlayerGameInput selectedRTSLayerPlayerGameInput;
   RTSLayerInfoPaintable towerInfoPaintable;
   JObject rtsPlayerLayerInterface;
   JObject layerPositionFinderInterface;
   RTSFormInput selectedRtsFormInput;

   void jfields_RTSPlayerGameInput()
   {
      InputFactory jtemp1;
      InputFactory jtemp2;
      Features jtemp3;
      InputFeatureFactory jtemp4;
      Features jtemp5;
      InputFeatureFactory jtemp6;
    jtemp1 = InputFactory_getInstance();
    this.inputProcessorArray = ((GameInputProcessor *) JR_newArray(sizeof(GameInputProcessor), jtemp1.MAX));
    jtemp2 = InputFactory_getInstance();
    this.removeInputProcessorArray = ((GameInputProcessor *) JR_newArray(sizeof(GameInputProcessor), jtemp2.MAX));
    jtemp4 = InputFeatureFactory_getInstance();
    jtemp6 = InputFeatureFactory_getInstance();
    jtemp3 = Features_getInstance();
    jtemp5 = Features_getInstance();
    this.isSingleKeyProcessing = jtemp3.isFeature(jtemp4.SINGLE_KEY_REPEAT_PRESS) || jtemp5.isFeature(jtemp6.SINGLE_KEY_PRESS);
    this.motionGestureInputList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.selectedRtsFormInput = NullRTSFormInputFactory_getInstance();
   }
   RTSPlayerGameInput jinit_RTSPlayerGameInput_7(AllBinaryGameCanvas gameCanvas, BasicArrayList inputList, int playerInputId, RTSLayerInfoPaintable towerInfoPaintable, JObject rtsPlayerLayerInterface, JObject layerPositionFinderInterface, JObject selectRTSLayerVisitorFactoryInterface)
   {
      {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        jinit_PlayerGameInput_3(inputList, (BasicArrayListD { }).jinit_BasicArrayListD_0(), playerInputId);
        jfields_RTSPlayerGameInput();
        this.initInputProcessors();
        this.gameCanvas = gameCanvas;
        this.inputList = inputList;
        this.towerInfoPaintable = towerInfoPaintable;
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.selectedRTSLayerPlayerGameInput = (SelectedRTSLayersPlayerGameInput { }).jinit_SelectedRTSLayersPlayerGameInput_5(this.getRTSLayerInfoPaintable(), this.getRtsPlayerLayerInterface(), this.inputList, playerInputId, selectRTSLayerVisitorFactoryInterface);
        if (this.rtsPlayerLayerInterface != (NullRTSLayer_jclinit(), NullRTSLayer_NULL_RTS_LAYER)) {
            this.setSelectedRtsFormInput(((RTSFormInput)((void * (*)(void *))JR_method(this.rtsPlayerLayerInterface, "getRTSFormInput"))(this.rtsPlayerLayerInterface)));
        }
        geographicMapCompositeInterface = ((JObject)(this.gameCanvas.getLayerManager()));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        this.scrollPlayerGameInput = (ScrollMapPlayerGameInput { }).jinit_ScrollMapPlayerGameInput_3(geographicMapInterface, this.inputList, playerInputId);
        this.layerPositionFinderInterface = layerPositionFinderInterface;
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        this.selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        if (this.selectedRtsFormInput != NullRTSFormInputFactory_getInstance()) {
            this.selectedRtsFormInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
   }
   virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
   {
      RTSLayerInfoPaintable jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("onDisplayChangeEvent"));
            jtemp7 = this.getRTSLayerInfoPaintable();
            jtemp7.update();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("onDisplayChangeEvent"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void left()
   {
      ScrollSelectionForm jtemp8;
        jtemp8 = ((ScrollSelectionForm)((void * (*)(void *))JR_method(this.rtsPlayerLayerInterface, "getCurrentScrollSelectionForm"))(this.rtsPlayerLayerInterface));
        jtemp8.processInputKey((Canvas_jclinit(), Canvas_LEFT));
   }
   virtual void right()
   {
      ScrollSelectionForm jtemp9;
        jtemp9 = ((ScrollSelectionForm)((void * (*)(void *))JR_method(this.rtsPlayerLayerInterface, "getCurrentScrollSelectionForm"))(this.rtsPlayerLayerInterface));
        jtemp9.processInputKey((Canvas_jclinit(), Canvas_RIGHT));
   }
   virtual void initInputProcessors()
   {
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_LEFT))] = (RTSPlayerLeftGameInputProcessor { }).jinit_RTSPlayerLeftGameInputProcessor_1(this);
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM0))] = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_LEFT))];
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_RIGHT))] = (RTSPlayerRightGameInputProcessor { }).jinit_RTSPlayerRightGameInputProcessor_1(this);
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_POUND))] = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_RIGHT))];
        this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM1))] = (RTSPlayerFireGameInputProcessor { }).jinit_RTSPlayerFireGameInputProcessor_1(this);
        this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM3))] = this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM1))];
        this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM3))] = this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM1))];
        this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_LEFT))] = this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM1))];
        this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_RIGHT))] = this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM1))];
        this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM0))] = this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM1))];
        this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_POUND))] = this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM1))];
        GameInputProcessorUtil_init((void *)(this.inputProcessorArray));
        GameInputProcessorUtil_init((void *)(this.removeInputProcessorArray));
   }
   virtual void processInput(AllBinaryLayerManager layerManager)
   {
      ScrollMapPlayerGameInput jtemp10;
      SelectedRTSLayersPlayerGameInput jtemp11;
      GameInputProcessor jtemp12;
      GameInputProcessor jtemp13;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            int size;
            int key;
            this.processMotionInput(layerManager);
            size = this.inputList.size();
            key = 0;
            { int index; for (index = 0; index < size; index++) {
                GameKeyEvent gameKeyEvent;
                gameKeyEvent = ((GameKeyEvent)(this.inputList.get_(index)));
                key = gameKeyEvent.getKey();
                jtemp10 = this.getScrollPlayerGameInput();
                jtemp10.processInputKey(key);
                jtemp11 = this.getSelectedBuildingPlayerGameInput();
                jtemp11.processInputKey(key);
                jtemp12 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), key)];
                jtemp12.processEvent(layerManager, gameKeyEvent);
                jtemp13 = this.removeInputProcessorArray[JR_index((void *)(this.removeInputProcessorArray), key)];
                jtemp13.processEvent(layerManager, gameKeyEvent);
            } }
            if (this.isIsSingleKeyProcessing()) {
                this.clear();
            } else {
                this.update();
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void processMotionInput(AllBinaryLayerManager layerManager)
   {
   }
   virtual void select(MotionGestureEvent motionGestureEvent)
   {
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      PlayerQueue jtemp20;
        GPoint point;
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        AllBinaryTiledLayer allBinaryTiledLayer;
        int x;
        int y;
        GeographicMapCellPosition geographicMapCellPosition;
        point = motionGestureEvent.getCurrentPoint();
        geographicMapCompositeInterface = ((JObject)(this.gameCanvas.getLayerManager()));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        x = point.getX() + allBinaryTiledLayer.getXP();
        y = point.getY() + allBinaryTiledLayer.getYP();
        geographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(x, y);
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            AllBinaryLayer layer;
            CollidableDestroyableDamageableLayer foundRTSLayer;
            jtemp20 = SecondaryPlayerQueueFactory_getInstance();
            jtemp20.add(SelectSound_getInstance());
            layer = ((AllBinaryLayer)((void * (*)(void *, void *))JR_method(this.layerPositionFinderInterface, "getLayerInterface"))(this.layerPositionFinderInterface, geographicMapCellPosition));
            if (layer == (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER)) {
                layer = CollidableDestroyableDamageableLayer_getNullInstance();
            } else {
                geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layer.getXP(), layer.getYP());
            }
            foundRTSLayer = ((CollidableDestroyableDamageableLayer)(layer));
            this.setSelectedRTSLayer(foundRTSLayer, geographicMapCellPosition);
        } else {
            CommonLabels commonLabels;
            commonLabels = CommonLabels_getInstance();
            jtemp19 = (StringMaker { }).jinit_StringMaker_0();
            jtemp18 = jtemp19.append(JR_lit("Off Of Map -"));
            jtemp17 = jtemp18.append(commonLabels.WIDTH_LABEL);
            jtemp16 = jtemp17.appendint(allBinaryTiledLayer.getWidth());
            jtemp15 = jtemp16.append(commonLabels.HEIGHT_LABEL);
            jtemp14 = jtemp15.appendint(allBinaryTiledLayer.getHeight());
            this.logUtil.putF(jtemp14.toString(), this, JR_lit("select"));
        }
   }
   virtual void setSelectedRTSLayer(CollidableDestroyableDamageableLayer rtsLayer, GeographicMapCellPosition geographicMapCellPosition)
   {
      SelectedRTSLayersPlayerGameInput jtemp21;
        jtemp21 = this.getSelectedBuildingPlayerGameInput();
        jtemp21.setSelectedRTSLayer(rtsLayer);
   }
   virtual void paint(Graphics graphics)
   {
      RTSFormInput jtemp22;
      BasicColorFactory jtemp23;
      SelectedRTSLayersPlayerGameInput jtemp24;
        GeographicMapCellPosition geographicMapCellPosition;
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        AllBinaryTiledLayer allBinaryTiledLayer;
        BasicArrayList list;
        int width;
        int height;
        jtemp22 = this.getSelectedRtsFormInput();
        geographicMapCellPosition = jtemp22.getSelectedGeographicCellPosition();
        geographicMapCompositeInterface = ((JObject)(this.gameCanvas.getLayerManager()));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        jtemp23 = BasicColorFactory_getInstance();
        graphics.setColor_1_int(jtemp23.GREEN.intValue());
        jtemp24 = this.getSelectedBuildingPlayerGameInput();
        list = jtemp24.getPaintSelectedRTSLayersList();
        width = 0;
        height = 0;
        if (list.size() > 0) {
            { int index; for (index = list.size() - 1; index >= 0; index--) {
                RTSLayer rtsLayer;
                rtsLayer = ((RTSLayer)(list.get_(index)));
                width = rtsLayer.getWidth();
                height = rtsLayer.getHeight();
                graphics.drawRect_4_intintintint(rtsLayer.getXP() - allBinaryTiledLayer.getXP(), rtsLayer.getYP() - allBinaryTiledLayer.getYP(), width, height);
            } }
        } else if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GPoint point;
            point = geographicMapCellPosition.getPoint();
            width = allBinaryTiledLayer.getCellWidth();
            height = allBinaryTiledLayer.getCellHeight();
            graphics.drawRect_4_intintintint(point.getX() - allBinaryTiledLayer.getXP(), point.getY() - allBinaryTiledLayer.getYP(), width, height);
        }
   }
   virtual void updatePaintable()
   {
   }
   virtual SelectedRTSLayersPlayerGameInput getSelectedBuildingPlayerGameInput()
   {
        return this.selectedRTSLayerPlayerGameInput;
   }
   virtual RTSFormInput getSelectedRtsFormInput()
   {
        return this.selectedRtsFormInput;
   }
   virtual void setSelectedRtsFormInput(RTSFormInput selectedRtsFormInput)
   {
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
      StringUtil jtemp28;
        jtemp28 = StringUtil_getInstance();
        jtemp27 = (StringMaker { }).jinit_StringMaker_0();
        jtemp26 = jtemp27.append(JR_lit("RTSFormInput: "));
        jtemp25 = jtemp26.append(jtemp28.toString1(selectedRtsFormInput));
        this.logUtil.putF(jtemp25.toString(), this, JR_lit("setSelectedRtsFormInput"));
        this.selectedRtsFormInput = selectedRtsFormInput;
   }
   virtual JObject getRtsPlayerLayerInterface()
   {
        return this.rtsPlayerLayerInterface;
   }
   virtual RTSLayerInfoPaintable getRTSLayerInfoPaintable()
   {
        return this.towerInfoPaintable;
   }
   virtual BasicArrayList getMotionGestureInputList()
   {
        return this.motionGestureInputList;
   }
   virtual AllBinaryGameCanvas getGameCanvas()
   {
        return this.gameCanvas;
   }
   virtual bool isIsSingleKeyProcessing()
   {
        return this.isSingleKeyProcessing;
   }
   virtual ScrollMapPlayerGameInput getScrollPlayerGameInput()
   {
        return this.scrollPlayerGameInput;
   }
};


void RTSPlayerGameInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


