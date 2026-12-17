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
import "BasicArrayListD"
import "BasicArrayListUtil"
import "RTSPlayerLayerInterface"
import "Visitor"
import "GameNotificationEvent"
import "SmallIntegerSingletonFactory"
import "BasicColorFactory"
import "RTSGameStrings"
import "BooleanFactory"
import "RTSLayerInfoPaintable"
import "SelectRTSLayerVisitorFactoryInterface"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryGameLayerManager"
import "RTSLayer"
import "Capital"
import "ErrorSound"
import "GameNotificationEventHandler"
import "UpgradeSound"
import "RTSPlayerGameInput"
import "DowngradeSound"
import "Canvas"
import "SelectedRTSLayersPlayerUpgradeGameInputProcessor"
import "SelectedRTSLayersPlayerDowngradeGameInputProcessor"
import "GameInputProcessorUtil"
import "GameKeyEvent"
import "AllBinaryLayerManager"
import "CollidableDestroyableDamageableLayer"
import "StringMaker"

public class SelectedRTSLayersPlayerGameInput : PlayerGameInput
{
public:
   GameInputProcessor * inputProcessorArray;
   BasicArrayList list;
   bool isSingleKeyProcessing;
   BasicArrayList selectedRTSLayersList;
   BasicArrayList preSelectedRTSLayersList;
   BasicArrayList paintSelectedRTSLayersList;
   JObject rtsPlayerLayerInterface;
   Visitor selectRTSLayerVisitorInterface;
   GameNotificationEvent upgradeGameNotificationEvent;
   GameNotificationEvent noMoneyGameNotificationEvent;
   GameNotificationEvent downgradeGameNotificationEvent;

   void jfields_SelectedRTSLayersPlayerGameInput()
   {
      InputFactory jtemp1;
      Features jtemp2;
      InputFeatureFactory jtemp3;
      Features jtemp4;
      InputFeatureFactory jtemp5;
      BasicArrayListUtil jtemp6;
    jtemp1 = InputFactory_getInstance();
    this.inputProcessorArray = ((GameInputProcessor *) JR_newArray(sizeof(GameInputProcessor), jtemp1.MAX));
    jtemp3 = InputFeatureFactory_getInstance();
    jtemp5 = InputFeatureFactory_getInstance();
    jtemp2 = Features_getInstance();
    jtemp4 = Features_getInstance();
    this.isSingleKeyProcessing = jtemp2.isFeature(jtemp3.SINGLE_KEY_REPEAT_PRESS) || jtemp4.isFeature(jtemp5.SINGLE_KEY_PRESS);
    this.selectedRTSLayersList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.preSelectedRTSLayersList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    jtemp6 = BasicArrayListUtil_getInstance();
    this.paintSelectedRTSLayersList = jtemp6.getImmutableInstance();
   }
   SelectedRTSLayersPlayerGameInput jinit_SelectedRTSLayersPlayerGameInput_5(RTSLayerInfoPaintable towerInfoPaintable, JObject rtsPlayerLayerInterface, BasicArrayList list, int playerInputId, JObject selectRTSLayerVisitorFactoryInterface)
   {
      RTSGameStrings jtemp7;
      BooleanFactory jtemp8;
      RTSGameStrings jtemp9;
      BooleanFactory jtemp10;
      RTSGameStrings jtemp11;
      BooleanFactory jtemp12;
      {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        BasicColorFactory basicColorFactory;
        jinit_PlayerGameInput_3(list, (BasicArrayListD { }).jinit_BasicArrayListD_0(), playerInputId);
        jfields_SelectedRTSLayersPlayerGameInput();
        this.initInputProcessors();
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.list = list;
        this.selectRTSLayerVisitorInterface = ((Visitor)((void * (*)(void *, void *))JR_method(selectRTSLayerVisitorFactoryInterface, "create"))(selectRTSLayerVisitorFactoryInterface, this));
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        basicColorFactory = BasicColorFactory_getInstance();
        jtemp7 = RTSGameStrings_getInstance();
        jtemp8 = BooleanFactory_getInstance();
        this.upgradeGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp7.UPGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp8.FALSE);
        jtemp9 = RTSGameStrings_getInstance();
        jtemp10 = BooleanFactory_getInstance();
        this.noMoneyGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp9.NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp10.FALSE);
        jtemp11 = RTSGameStrings_getInstance();
        jtemp12 = BooleanFactory_getInstance();
        this.downgradeGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp11.DOWNGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp12.FALSE);
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        geographicMapCompositeInterface = ((JObject)(allBinaryGameLayerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        this.upgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.downgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
   }
   virtual bool isSelected(RTSLayer rtsLayer)
   {
        if (this.selectedRTSLayersList.contains(rtsLayer)) {
            return true;
        } else {
            return false;
        }
   }
   virtual void upgrade()
   {
      GameNotificationEventHandler jtemp13;
      GameNotificationEventHandler jtemp14;
        bool anyChanged;
        anyChanged = false;
        { int index; for (index = this.selectedRTSLayersList.size() - 1; index >= 0; index--) {
            RTSLayer rtsLayer;
            rtsLayer = ((RTSLayer)(this.selectedRTSLayersList.get_(index)));
            if (rtsLayer.isUpgradeable()) {
                Capital capital;
                int upgradeCost;
                capital = ((Capital)((void * (*)(void *))JR_method(this.rtsPlayerLayerInterface, "getCapital"))(this.rtsPlayerLayerInterface));
                upgradeCost = rtsLayer.getUpgradeCost();
                if (upgradeCost <= capital.getTotalMoney()) {
                    anyChanged = 1;
                    ((void (*)(void *, void *))JR_method(this.rtsPlayerLayerInterface, "add"))(this.rtsPlayerLayerInterface, UpgradeSound_getInstance());
                    rtsLayer.upgrade();
                    capital.removeMoney(upgradeCost);
                    if (!((bool (*)(void *))JR_method(this.rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(this.rtsPlayerLayerInterface)) {
                        jtemp14 = GameNotificationEventHandler_getInstance();
                        jtemp14.fireEvent(this.upgradeGameNotificationEvent);
                    }
                } else {
                    ((void (*)(void *, void *))JR_method(this.rtsPlayerLayerInterface, "add"))(this.rtsPlayerLayerInterface, ErrorSound_getInstance());
                    if (!((bool (*)(void *))JR_method(this.rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(this.rtsPlayerLayerInterface)) {
                        jtemp13 = GameNotificationEventHandler_getInstance();
                        jtemp13.fireEvent(this.noMoneyGameNotificationEvent);
                    }
                }
            }
        } }
        if (anyChanged) {
            RTSPlayerGameInput rtsPlayerGameInput;
            rtsPlayerGameInput = (((RTSPlayerGameInput)(((PlayerGameInput)((void * (*)(void *))JR_method(this.rtsPlayerLayerInterface, "getPlayerGameInput"))(this.rtsPlayerLayerInterface)))));
            rtsPlayerGameInput.updatePaintable();
        }
   }
   virtual void downgrade()
   {
      GameNotificationEventHandler jtemp15;
        bool anyChanged;
        anyChanged = false;
        
        { int index; for (index = this.selectedRTSLayersList.size(); --index >= 0; ) {
            RTSLayer rtsLayer;
            rtsLayer = ((RTSLayer)(this.selectedRTSLayersList.get_(index)));
            if (rtsLayer.isDowngradeable()) {
                int downgradeCost;
                Capital capital;
                anyChanged = 1;
                ((void (*)(void *, void *))JR_method(this.rtsPlayerLayerInterface, "add"))(this.rtsPlayerLayerInterface, DowngradeSound_getInstance());
                downgradeCost = rtsLayer.getDowngradeCost();
                rtsLayer.downgrade();
                capital = ((Capital)((void * (*)(void *))JR_method(this.rtsPlayerLayerInterface, "getCapital"))(this.rtsPlayerLayerInterface));
                capital.addMoney(downgradeCost);
                if (!((bool (*)(void *))JR_method(this.rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(this.rtsPlayerLayerInterface)) {
                    jtemp15 = GameNotificationEventHandler_getInstance();
                    jtemp15.fireEvent(this.downgradeGameNotificationEvent);
                }
            }
        } }
        if (anyChanged) {
            RTSPlayerGameInput rtsPlayerGameInput;
            rtsPlayerGameInput = (((RTSPlayerGameInput)(((PlayerGameInput)((void * (*)(void *))JR_method(this.rtsPlayerLayerInterface, "getPlayerGameInput"))(this.rtsPlayerLayerInterface)))));
            rtsPlayerGameInput.updatePaintable();
        }
   }
   virtual void initInputProcessors()
   {
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM1))] = (SelectedRTSLayersPlayerUpgradeGameInputProcessor { }).jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor_1(this);
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM3))] = (SelectedRTSLayersPlayerDowngradeGameInputProcessor { }).jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1(this);
        GameInputProcessorUtil_init((void *)(this.inputProcessorArray));
   }
   virtual void processInputKey(int key)
   {
      GameInputProcessor jtemp17;
        if (this.selectedRTSLayersList != null) {
            jtemp17 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), key)];
            jtemp17.processEvent(AllBinaryGameLayerManager_getNullInstance(), (GameKeyEvent_jclinit(), GameKeyEvent_NONE));
        }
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
            size = this.list.size();
            key = 0;
            { int index; for (index = 0; index < size; index++) {
                GameKeyEvent gameKeyEvent;
                gameKeyEvent = ((GameKeyEvent)(this.list.get_(index)));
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
   virtual BasicArrayList getSelectedBasicArrayList()
   {
        return this.selectedRTSLayersList;
   }
   virtual void addSelectedRTSLayer(RTSLayer selectedLayer)
   {
      BasicArrayListUtil jtemp18;
        jtemp18 = BasicArrayListUtil_getInstance();
        this.paintSelectedRTSLayersList = jtemp18.getImmutableInstance();
        if (selectedLayer == CollidableDestroyableDamageableLayer_getNullInstance()) {
            this.deselectAll();
            this.selectedRTSLayersList.clear();
        } else {
            if (!this.selectedRTSLayersList.contains(selectedLayer)) {
                this.selectedRTSLayersList.add(selectedLayer);
            }
        }
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList;
   }
   virtual void setSelectedRTSLayer(CollidableDestroyableDamageableLayer selectedLayer)
   {
      BasicArrayListUtil jtemp19;
      BasicArrayList jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Selected Layer: "));
        if (selectedLayer != null) {
            stringBuffer.append(selectedLayer.getName());
        }
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("setSelectedRTSLayer"));
        jtemp19 = BasicArrayListUtil_getInstance();
        this.paintSelectedRTSLayersList = jtemp19.getImmutableInstance();
        this.selectRTSLayerVisitorInterface.visit(selectedLayer);
        this.deselectAll();
        if (this.selectedRTSLayersList.size() > 0) {
            BasicArrayList tempList;
            jtemp20 = this.getPreSelectedRTSLayersList();
            jtemp20.clear();
            tempList = this.getPreSelectedRTSLayersList();
            this.preSelectedRTSLayersList = this.selectedRTSLayersList;
            this.selectedRTSLayersList = tempList;
            jtemp23 = (StringMaker { }).jinit_StringMaker_0();
            jtemp22 = jtemp23.append(JR_lit("Preselected: "));
            jtemp21 = jtemp22.append(this.preSelectedRTSLayersList.toString());
            this.logUtil.putF(jtemp21.toString(), this, JR_lit("setSelectedRTSLayer"));
        }
        if (selectedLayer != CollidableDestroyableDamageableLayer_getNullInstance()) {
            this.selectedRTSLayersList.add(selectedLayer);
        }
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList;
   }
   virtual CollidableDestroyableDamageableLayer getLastSelectedRtsLayer()
   {
        if (this.isAnyRTSLayerSelected()) {
            return ((CollidableDestroyableDamageableLayer)(this.selectedRTSLayersList.get_(this.selectedRTSLayersList.size() - 1)));
        } else {
            return CollidableDestroyableDamageableLayer_getNullInstance();
        }
   }
   virtual void selectAllPreselected()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Select all Preselected: "));
        stringBuffer.append(this.preSelectedRTSLayersList.toString());
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selectAllPreselected"));
        { int index; for (index = this.preSelectedRTSLayersList.size() - 1; index >= 0; index--) {
            RTSLayer rtsLayer;
            rtsLayer = ((RTSLayer)(this.preSelectedRTSLayersList.get_(index)));
            rtsLayer.select();
        } }
   }
   virtual void deselectAllPreselected()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Deselect all Preselected: "));
        stringBuffer.append(this.preSelectedRTSLayersList.toString());
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("deselectAllPreselected"));
        { int index; for (index = this.preSelectedRTSLayersList.size() - 1; index >= 0; index--) {
            RTSLayer rtsLayer;
            rtsLayer = ((RTSLayer)(this.preSelectedRTSLayersList.get_(index)));
            rtsLayer.deselect();
        } }
        this.preSelectedRTSLayersList.clear();
   }
   virtual void deselectAll()
   {
        { int index; for (index = this.selectedRTSLayersList.size() - 1; index >= 0; index--) {
            RTSLayer rtsLayer;
            rtsLayer = ((RTSLayer)(this.selectedRTSLayersList.get_(index)));
            rtsLayer.deselect();
        } }
   }
   virtual bool isAnyRTSLayerSelected()
   {
        if (this.selectedRTSLayersList.size() == 0) {
            return false;
        }
        return true;
   }
   virtual BasicArrayList getPaintSelectedRTSLayersList()
   {
        return this.paintSelectedRTSLayersList;
   }
   virtual BasicArrayList getPreSelectedRTSLayersList()
   {
        return this.preSelectedRTSLayersList;
   }
};


void SelectedRTSLayersPlayerGameInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


