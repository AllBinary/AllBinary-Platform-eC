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
import "RTSPlayerGameInput"
import "BaseMotionGestureEventListener"
import "GameStateFactory"
import "RectangleCollisionUtil"
import "TouchMotionGestureFactory"
import "MotionGestureInput"
import "TouchButtonsBuilderFactory"
import "GameNotificationEvent"
import "CollidableDestroyableDamageableLayer"
import "BasicColorFactory"
import "RTSGameStrings"
import "SmallIntegerSingletonFactory"
import "BooleanFactory"
import "BasicMotionGesturesHandler"
import "AllBinaryGameCanvas"
import "BasicArrayList"
import "RTSLayerInfoPaintable"
import "RTSPlayerLayerInterface"
import "LayerPositionFinderInterface"
import "SelectRTSLayerVisitorFactoryInterface"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryGameLayerManager"
import "MotionGestureEvent"
import "RTSFormInput"
import "GPoint"
import "ABCustomItem"
import "AllBinaryLayerManager"
import "PointFactory"
import "CommonSeps"
import "StringMaker"
import "RTSLayer"
import "ViewPositionBase"
import "ScrollSelectionForm"
import "LogUtil"
import "CommonLabels"
import "StringUtil"
import "ErrorSound"
import "GameNotificationEventHandler"
import "EndLevelNoBuildingSelectedTouchButtonsBuilder"
import "NoBuildingSelectedTouchButtonsBuilder"
import "SelectBuildingSound"
import "EndLevelTouchButtonsBuilder"
import "RTSTouchButtonsBuilder"
import "GeographicMapCellPosition"
import "MultiSelectPaintable"
import "NullInitUpdatePaintable"
import "Graphics"

public class HumanRTSPlayerGameInput : RTSPlayerGameInput
{
public:
   bool isDragging;
   GameStateFactory gameStateFactory;
   RectangleCollisionUtil rectangleCollisionUtil;
   TouchMotionGestureFactory touchMotionGestureFactory;
   MotionGestureInput PRESSED;
   MotionGestureInput RELEASED;
   TouchButtonsBuilderFactory touchButtonsBuilderFactory;
   GameNotificationEvent notYoursGameNotificationEvent;
   CollidableDestroyableDamageableLayer selectedRtsLayer;
   GPoint startPoint;
   GPoint endPoint;
   JString POSSIBLE;
   JString AT;
   JString METHOD;
   JString ADDING;
   JString SPACE;
   MultiSelectPaintable multiSelectPaintable;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BaseMotionGestureEventListener") || !strcmp(jname, "EventListenerInterface") || RTSPlayerGameInput::jimplements(jname);
   }

   void jfields_HumanRTSPlayerGameInput()
   {
      PointFactory jtemp13;
      PointFactory jtemp14;
      CommonSeps jtemp15;
    this.isDragging = false;
    this.gameStateFactory = GameStateFactory_getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil_getInstance();
    this.touchMotionGestureFactory = TouchMotionGestureFactory_getInstance();
    this.PRESSED = this.touchMotionGestureFactory.PRESSED;
    this.RELEASED = this.touchMotionGestureFactory.RELEASED;
    this.selectedRtsLayer = CollidableDestroyableDamageableLayer_getNullInstance();
    jtemp13 = PointFactory_getInstance();
    this.startPoint = jtemp13.ZERO_ZERO;
    jtemp14 = PointFactory_getInstance();
    this.endPoint = jtemp14.ZERO_ZERO;
    this.POSSIBLE = JR_lit("Possible: ");
    this.AT = JR_lit("At: ");
    this.METHOD = JR_lit("makeSelection");
    this.ADDING = JR_lit("Adding: ");
    jtemp15 = CommonSeps_getInstance();
    this.SPACE = jtemp15.SPACE;
    this.multiSelectPaintable = (MultiSelectPaintable { }).jinit_MultiSelectPaintable_0();
   }
   HumanRTSPlayerGameInput jinit_HumanRTSPlayerGameInput_8(AllBinaryGameCanvas gameCanvas, BasicArrayList inputList, int playerInputId, RTSLayerInfoPaintable towerInfoPaintable, JObject rtsPlayerLayerInterface, JObject layerPositionFinderInterface, JObject selectRTSLayerVisitorFactoryInterface, TouchButtonsBuilderFactory touchButtonsBuilderFactory)
   {
      RTSGameStrings jtemp1;
      SmallIntegerSingletonFactory jtemp2;
      BooleanFactory jtemp3;
      BasicMotionGesturesHandler jtemp4;
      {
        BasicColorFactory basicColorFactory;
        jinit_RTSPlayerGameInput_7(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface);
        jfields_HumanRTSPlayerGameInput();
        this.touchButtonsBuilderFactory = touchButtonsBuilderFactory;
        basicColorFactory = BasicColorFactory_getInstance();
        jtemp1 = RTSGameStrings_getInstance();
        jtemp2 = SmallIntegerSingletonFactory_getInstance();
        jtemp3 = BooleanFactory_getInstance();
        this.notYoursGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp1.NOT_YOURS, jtemp2.getAt(2), basicColorFactory.PINK, jtemp3.FALSE);
        jtemp4 = BasicMotionGesturesHandler_getInstance();
        jtemp4.addListenerInterface(this);
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        geographicMapCompositeInterface = ((JObject)(allBinaryGameLayerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        this.notYoursGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
   }
   bool processDraggingMotionInput(AllBinaryLayerManager layerManager)
   {
      BasicArrayList jtemp5;
      BasicArrayList jtemp6;
      ScrollSelectionForm jtemp7;
      JObject jtemp8;
      SelectedRTSLayersPlayerGameInput jtemp9;
      SelectedRTSLayersPlayerGameInput jtemp10;
      ScrollSelectionForm jtemp11;
      JObject jtemp12;
        MotionGestureEvent motionGestureEvent;
        MotionGestureInput motionGestureInput;
        RTSFormInput rtsFormInput;
        jtemp6 = this.getMotionGestureInputList();
        jtemp5 = this.getMotionGestureInputList();
        motionGestureEvent = ((MotionGestureEvent)(jtemp5.get_(jtemp6.size() - 1)));
        motionGestureInput = motionGestureEvent.getMotionGesture();
        rtsFormInput = this.getSelectedRtsFormInput();
        if (motionGestureInput == this.PRESSED) {
            GPoint point;
            point = motionGestureEvent.getCurrentPoint();
            jtemp12 = this.getRtsPlayerLayerInterface();
            jtemp11 = ((ScrollSelectionForm)((void * (*)(void *))JR_method(jtemp12, "getCurrentScrollSelectionForm"))(jtemp12));
            if (jtemp11.isInForm(point)) {
                this.isDragging = rtsFormInput.processSticky(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
            }
        } else if (motionGestureInput == this.RELEASED) {
            GPoint point;
            point = motionGestureEvent.getCurrentPoint();
            jtemp8 = this.getRtsPlayerLayerInterface();
            jtemp7 = ((ScrollSelectionForm)((void * (*)(void *))JR_method(jtemp8, "getCurrentScrollSelectionForm"))(jtemp8));
            if (jtemp7.isInForm(point)) {
                rtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
            } else if (rtsFormInput.isStickyItemSelected()) {
                RTSFormInput previousRtsFormInput;
                previousRtsFormInput = rtsFormInput;
                this.select(motionGestureEvent);
                jtemp9 = this.getSelectedBuildingPlayerGameInput();
                jtemp9.selectAllPreselected();
                previousRtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
                jtemp10 = this.getSelectedBuildingPlayerGameInput();
                jtemp10.deselectAllPreselected();
            } else {
                this.select(motionGestureEvent);
            }
            rtsFormInput.setStickyItemSelected(false);
            rtsFormInput.setSelectedStickyItem(ABCustomItem_getNullInstance());
            rtsFormInput.setSelectedStickyItemIndex(-1);
            return true;
        }
        return false;
   }
   void makeSelection()
   {
      PlayerOwnedRTSLayers jtemp16;
      JObject jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      SelectedRTSLayersPlayerGameInput jtemp21;
      SelectedRTSLayersPlayerGameInput jtemp22;
        BasicArrayList rtsLayerList;
        int rectX1;
        int rectY1;
        int rectX2;
        int rectY2;
        StringMaker stringBuffer;
        RTSLayer rtsLayer;
        CollidableDestroyableDamageableLayer gameLayer;
        jtemp17 = this.getRtsPlayerLayerInterface();
        jtemp16 = ((PlayerOwnedRTSLayers)((void * (*)(void *))JR_method(jtemp17, "getPlayerOwnedRTSLayers"))(jtemp17));
        rtsLayerList = jtemp16.rtsLayerList;
        rectX1 = this.startPoint.getX();
        rectY1 = this.startPoint.getY();
        rectX2 = this.endPoint.getX();
        rectY2 = this.endPoint.getY();
        if (rectX1 > rectX2) {
            rectX2 = rectX1;
            rectX1 = this.endPoint.getX();
        }
        if (rectY1 > rectY2) {
            rectY2 = rectY1;
            rectY1 = this.endPoint.getY();
        }
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.AT);
        stringBuffer.appendint(rectX1);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectY1);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectX2);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectY2);
        this.logUtil.putF(stringBuffer.toString(), this, this.METHOD);
        rtsLayer = null;
        { int index; for (index = rtsLayerList.size() - 1; index >= 0; index--) {
            ViewPositionBase viewPosition;
            rtsLayer = ((RTSLayer)(rtsLayerList.get_(index)));
            stringBuffer.delete_(0, stringBuffer.length());
            viewPosition = rtsLayer.getViewPosition();
            stringBuffer.append(this.POSSIBLE);
            stringBuffer.append(rtsLayer.getName());
            stringBuffer.append(this.SPACE);
            stringBuffer.append(this.AT);
            stringBuffer.appendint((viewPosition.getX() + rtsLayer.getHalfWidth()));
            stringBuffer.append(this.SPACE);
            stringBuffer.appendint((viewPosition.getY() + rtsLayer.getHalfHeight()));
            this.logUtil.putF(stringBuffer.toString(), this, this.METHOD);
            if (this.rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, viewPosition.getX() + rtsLayer.getHalfWidth(), viewPosition.getY() + rtsLayer.getHalfHeight())) {
                jtemp20 = (StringMaker { }).jinit_StringMaker_0();
                jtemp19 = jtemp20.append(this.ADDING);
                jtemp18 = jtemp19.append(rtsLayer.getName());
                this.logUtil.putF(jtemp18.toString(), this, this.METHOD);
                rtsLayer.select();
                jtemp21 = this.getSelectedBuildingPlayerGameInput();
                jtemp21.addSelectedRTSLayer(rtsLayer);
            }
        } }
        jtemp22 = this.getSelectedBuildingPlayerGameInput();
        gameLayer = jtemp22.getLastSelectedRtsLayer();
        if (gameLayer != CollidableDestroyableDamageableLayer_getNullInstance()) {
            RTSLayer lastRTSLayer;
            lastRTSLayer = ((RTSLayer)(gameLayer));
            if (lastRTSLayer.getScrollSelectionForm() != ScrollSelectionForm_getNullScrollSelectionForm()) {
                this.updateForm(lastRTSLayer.getScrollSelectionForm(), lastRTSLayer.getRTSFormInput());
                this.setSelectedRtsLayer(lastRTSLayer);
            }
        }
        this.updatePaintable();
   }
   void processSelectionBoxMotionInput(AllBinaryLayerManager layerManager)
   {
      BasicArrayList jtemp23;
      PointFactory jtemp24;
      PointFactory jtemp25;
      BasicArrayList jtemp26;
        jtemp26 = this.getMotionGestureInputList();
        { int index; for (index = jtemp26.size() - 1; index >= 0; index--) {
            MotionGestureEvent motionGestureEvent;
            MotionGestureInput motionGestureInput;
            GPoint point;
            jtemp23 = this.getMotionGestureInputList();
            motionGestureEvent = ((MotionGestureEvent)(jtemp23.get_(index)));
            motionGestureInput = motionGestureEvent.getMotionGesture();
            point = motionGestureEvent.getCurrentPoint();
            if (motionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                this.startPoint = point;
                this.endPoint = point;
            } else if (motionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                this.endPoint = point;
                this.makeSelection();
                jtemp24 = PointFactory_getInstance();
                this.startPoint = jtemp24.ZERO_ZERO;
                jtemp25 = PointFactory_getInstance();
                this.endPoint = jtemp25.ZERO_ZERO;
            } else {
                this.endPoint = point;
            }
        } }
   }
   virtual void processMotionInput(AllBinaryLayerManager layerManager)
   {
      BasicArrayList jtemp27;
      BasicArrayList jtemp28;
        jtemp27 = this.getMotionGestureInputList();
        if (jtemp27.size() > 0) {
            bool endDrag;
            endDrag = this.processDraggingMotionInput(layerManager);
            if (!this.isDragging) {
                this.processSelectionBoxMotionInput(layerManager);
            }
            if (endDrag) {
                this.isDragging = 0;
            }
        }
        jtemp28 = this.getMotionGestureInputList();
        jtemp28.clear();
   }
   virtual void setSelectedRtsFormInput(RTSFormInput selectedRtsFormInput)
   {
      StringMaker jtemp29;
      StringMaker jtemp30;
      StringMaker jtemp31;
      CommonLabels jtemp32;
      StringUtil jtemp33;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        jtemp32 = CommonLabels_getInstance();
        jtemp33 = StringUtil_getInstance();
        jtemp31 = (StringMaker { }).jinit_StringMaker_0();
        jtemp30 = jtemp31.append(jtemp32.START);
        jtemp29 = jtemp30.append(jtemp33.toString1(selectedRtsFormInput));
        this.logUtil.putF(jtemp29.toString(), this, JR_lit("setSelectedRtsFormInput"));
        RTSPlayerGameInput::setSelectedRtsFormInput(selectedRtsFormInput);
        this.setSelectedRtsLayer(CollidableDestroyableDamageableLayer_getNullInstance());
   }
   void updateFormForLayer(RTSLayer rtsLayer)
   {
      JObject jtemp34;
      JObject jtemp35;
      JObject jtemp36;
      JObject jtemp37;
      SelectedRTSLayersPlayerGameInput jtemp38;
      SelectedRTSLayersPlayerGameInput jtemp39;
        ScrollSelectionForm scrollSelectionForm;
        scrollSelectionForm = rtsLayer.getScrollSelectionForm();
        jtemp34 = this.getRtsPlayerLayerInterface();
        if (scrollSelectionForm != ScrollSelectionForm_getNullScrollSelectionForm() && ((Group *)((void * (*)(void *))JR_method(jtemp34, "getGroupInterface"))(jtemp34))[0] == rtsLayer.getGroupInterface()[0]) {
            this.updateForm(scrollSelectionForm, rtsLayer.getRTSFormInput());
            jtemp39 = this.getSelectedBuildingPlayerGameInput();
            jtemp39.setSelectedRTSLayer(CollidableDestroyableDamageableLayer_getNullInstance());
            this.setSelectedRtsLayer(rtsLayer);
        } else {
            jtemp36 = this.getRtsPlayerLayerInterface();
            jtemp35 = this.getRtsPlayerLayerInterface();
            ((void (*)(void *, void *))JR_method(jtemp35, "setCurrentScrollSelectionForm"))(jtemp35, ((ScrollSelectionForm)((void * (*)(void *))JR_method(jtemp36, "getBuildingScrollSelectionForm"))(jtemp36)));
            jtemp37 = this.getRtsPlayerLayerInterface();
            this.setSelectedRtsFormInput(((RTSFormInput)((void * (*)(void *))JR_method(jtemp37, "getRTSFormInput"))(jtemp37)));
            jtemp38 = this.getSelectedBuildingPlayerGameInput();
            jtemp38.setSelectedRTSLayer(CollidableDestroyableDamageableLayer_getNullInstance());
        }
   }
   void updateForm(ScrollSelectionForm scrollSelectionForm, RTSFormInput rtfFormInput)
   {
      JObject jtemp40;
        jtemp40 = this.getRtsPlayerLayerInterface();
        ((void (*)(void *, void *))JR_method(jtemp40, "setCurrentScrollSelectionForm"))(jtemp40, scrollSelectionForm);
        this.setSelectedRtsFormInput(rtfFormInput);
   }
   virtual void setSelectedRTSLayer(CollidableDestroyableDamageableLayer rtSLayer, GeographicMapCellPosition geographicMapCellPosition)
   {
      JObject jtemp41;
      JObject jtemp42;
      GameNotificationEventHandler jtemp43;
      JObject jtemp44;
      JObject jtemp45;
      JObject jtemp46;
      SelectedRTSLayersPlayerGameInput jtemp47;
      JObject jtemp48;
      RTSFormInput jtemp49;
      SelectedRTSLayersPlayerGameInput jtemp50;
        AllBinaryGameCanvas gameCanvas;
        jtemp41 = this.getRtsPlayerLayerInterface();
        if (rtSLayer != CollidableDestroyableDamageableLayer_getNullInstance() && ((Group *)((void * (*)(void *))JR_method(jtemp41, "getGroupInterface"))(jtemp41))[0] != rtSLayer.getGroupInterface()[0]) {
            jtemp42 = this.getRtsPlayerLayerInterface();
            ((void (*)(void *, void *))JR_method(jtemp42, "add"))(jtemp42, ErrorSound_getInstance());
            jtemp43 = GameNotificationEventHandler_getInstance();
            jtemp43.fireEvent(this.notYoursGameNotificationEvent);
            return;
        }
        gameCanvas = this.getGameCanvas();
        if (rtSLayer != CollidableDestroyableDamageableLayer_getNullInstance()) {
            RTSLayer rtsLayer;
            jtemp48 = this.getRtsPlayerLayerInterface();
            ((void (*)(void *, void *))JR_method(jtemp48, "add"))(jtemp48, SelectBuildingSound_getInstance());
            rtsLayer = ((RTSLayer)(rtSLayer));
            rtsLayer.select();
            this.updateFormForLayer(rtsLayer);
            if (gameCanvas.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
                if (rtsLayer.isSelfUpgradeable()) {
                    gameCanvas.updateCurrentTouchInputFactory((RTSTouchButtonsBuilder { }).jinit_RTSTouchButtonsBuilder_0());
                } else {
                    gameCanvas.updateCurrentTouchInputFactory((NoBuildingSelectedTouchButtonsBuilder { }).jinit_NoBuildingSelectedTouchButtonsBuilder_0());
                }
            } else {
                EndLevelTouchButtonsBuilder endLevelTouchButtonsBuilder;
                endLevelTouchButtonsBuilder = (EndLevelTouchButtonsBuilder { }).jinit_EndLevelTouchButtonsBuilder_0();
                if (this.touchButtonsBuilderFactory != null) {
                    endLevelTouchButtonsBuilder.add(this.touchButtonsBuilderFactory.getInstance());
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelTouchButtonsBuilder);
            }
        } else {
            this.logUtil.putF(JR_lit("Set Player Default Form"), this, JR_lit("setSelectedRTSLayer"));
            jtemp45 = this.getRtsPlayerLayerInterface();
            jtemp44 = this.getRtsPlayerLayerInterface();
            ((void (*)(void *, void *))JR_method(jtemp44, "setCurrentScrollSelectionForm"))(jtemp44, ((ScrollSelectionForm)((void * (*)(void *))JR_method(jtemp45, "getBuildingScrollSelectionForm"))(jtemp45)));
            jtemp46 = this.getRtsPlayerLayerInterface();
            this.setSelectedRtsFormInput(((RTSFormInput)((void * (*)(void *))JR_method(jtemp46, "getRTSFormInput"))(jtemp46)));
            jtemp47 = this.getSelectedBuildingPlayerGameInput();
            jtemp47.setSelectedRTSLayer(CollidableDestroyableDamageableLayer_getNullInstance());
            if (gameCanvas.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
                gameCanvas.updateCurrentTouchInputFactory((NoBuildingSelectedTouchButtonsBuilder { }).jinit_NoBuildingSelectedTouchButtonsBuilder_0());
            } else {
                EndLevelNoBuildingSelectedTouchButtonsBuilder endLevelNoBuildingSelectedTouchButtonsBuilder;
                endLevelNoBuildingSelectedTouchButtonsBuilder = (EndLevelNoBuildingSelectedTouchButtonsBuilder { }).jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder_0();
                if (this.touchButtonsBuilderFactory != null) {
                    endLevelNoBuildingSelectedTouchButtonsBuilder.add(this.touchButtonsBuilderFactory.getInstance());
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelNoBuildingSelectedTouchButtonsBuilder);
            }
        }
        jtemp49 = this.getSelectedRtsFormInput();
        jtemp49.setSelectedGeographicCellPosition(geographicMapCellPosition);
        jtemp50 = this.getSelectedBuildingPlayerGameInput();
        jtemp50.setSelectedRTSLayer(rtSLayer);
        this.updatePaintable();
   }
   virtual void updatePaintable()
   {
      SelectedRTSLayersPlayerGameInput jtemp51;
      RTSLayerInfoPaintable jtemp52;
      RTSLayerInfoPaintable jtemp53;
      RTSLayerInfoPaintable jtemp54;
        BasicArrayList list;
        jtemp51 = this.getSelectedBuildingPlayerGameInput();
        list = jtemp51.getSelectedBasicArrayList();
        if (list.size() > 1) {
            JObject geographicMapCompositeInterface;
            BasicGeographicMap geographicMapInterface;
            geographicMapCompositeInterface = ((JObject)(this.getGameCanvas()));
            geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
            this.multiSelectPaintable.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
            this.multiSelectPaintable.update_1(list);
            jtemp54 = this.getRTSLayerInfoPaintable();
            jtemp54.updateRTSLayerInfoSelection(this.multiSelectPaintable);
        } else if (list.size() == 1) {
            RTSLayer rtsLayer;
            rtsLayer = ((RTSLayer)(list.get_(0)));
            jtemp53 = this.getRTSLayerInfoPaintable();
            jtemp53.updateRTSLayerInfoSelection(rtsLayer.createHudPaintable());
        } else {
            jtemp52 = this.getRTSLayerInfoPaintable();
            jtemp52.updateRTSLayerInfoInit(NullInitUpdatePaintable_getInstance());
        }
   }
   virtual void paint(Graphics graphics)
   {
      PointFactory jtemp55;
      PointFactory jtemp56;
      BasicColorFactory jtemp57;
        RTSPlayerGameInput::paint(graphics);
        jtemp55 = PointFactory_getInstance();
        jtemp56 = PointFactory_getInstance();
        if (this.startPoint != jtemp55.ZERO_ZERO && this.endPoint != jtemp56.ZERO_ZERO) {
            int rectX1;
            int rectY1;
            int rectX2;
            int rectY2;
            jtemp57 = BasicColorFactory_getInstance();
            graphics.setColor_1_int(jtemp57.RED.intValue());
            rectX1 = this.startPoint.getX();
            rectY1 = this.startPoint.getY();
            rectX2 = this.endPoint.getX();
            rectY2 = this.endPoint.getY();
            if (rectX1 > rectX2) {
                rectX2 = rectX1;
                rectX1 = this.endPoint.getX();
            }
            if (rectY1 > rectY2) {
                rectY2 = rectY1;
                rectY1 = this.endPoint.getY();
            }
            graphics.drawRect_4_intintintint(rectX1, rectY1, rectX2 - rectX1, rectY2 - rectY1);
        }
   }
   virtual void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
   {
      BasicArrayList jtemp58;
        jtemp58 = this.getMotionGestureInputList();
        jtemp58.add(motionGestureEvent);
   }
   virtual void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
   {
   }
   CollidableDestroyableDamageableLayer getSelectedRtsLayer()
   {
        return this.selectedRtsLayer;
   }
   void setSelectedRtsLayer(CollidableDestroyableDamageableLayer selectedRtsLayer)
   {
        this.selectedRtsLayer = selectedRtsLayer;
   }
};


void HumanRTSPlayerGameInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


