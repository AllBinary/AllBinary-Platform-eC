/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RTSFormInput"
import "SmallIntegerSingletonFactory"
import "GameNotificationEvent"
import "BasicColorFactory"
import "RTSGameStrings"
import "BooleanFactory"
import "WorkWaypoint"
import "Group"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryGameLayerManager"
import "RTSLayer"
import "GeographicMapCellPositionAreaBase"
import "GeographicMapCellPosition"
import "Layer"
import "AdvancedRTSPlayerLayerInterface"
import "CollidableDestroyableDamageableLayer"
import "GPoint"
import "RTSPlayerLayerInterface"
import "AllBinaryLayerManager"
import "ABCustomItem"
import "Capital"
import "StringMaker"
import "ErrorSound"
import "GameNotificationEventHandler"
import "BuildingSound"
import "AssignWaypointsUtil"
import "UnitLayer"
import "AdvancedRTSGameLayer"
import "PlayersSingletonFactory"
import "AdvancedPlayerOwnedRTSLayers"

public class UnitRTSFormInput : RTSFormInput
{
public:
   GameNotificationEvent noMoneyGameNotificationEvent;
   GameNotificationEvent newUnitGameNotificationEvent;
   UnitRTSFormInput jinit_UnitRTSFormInput_1(Group * groupInterface)
   {
      RTSGameStrings jtemp2;
      BooleanFactory jtemp3;
      RTSGameStrings jtemp4;
      BooleanFactory jtemp5;
      ABHashtable jtemp6;
      {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        BasicColorFactory basicColorFactory;
        jinit_RTSFormInput_1((void *)(groupInterface));
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        basicColorFactory = BasicColorFactory_getInstance();
        jtemp2 = RTSGameStrings_getInstance();
        jtemp3 = BooleanFactory_getInstance();
        this.noMoneyGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp2.NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, jtemp3.FALSE);
        jtemp4 = RTSGameStrings_getInstance();
        jtemp5 = BooleanFactory_getInstance();
        this.newUnitGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp4.NEW_UNIT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, jtemp5.FALSE);
        jtemp6 = this.getHashtable();
        jtemp6.put((WorkWaypoint_jclinit(), WorkWaypoint_ID), smallIntegerSingletonFactory.getAt(50));
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        RTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        geographicMapCompositeInterface = ((JObject)(allBinaryGameLayerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.newUnitGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
   }
   virtual void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int itemIndex)
   {
      ABHashtable jtemp7;
      ABHashtable jtemp8;
        RTSLayer associatedRtsLayer2;
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea;
        GeographicMapCellPosition geographicMapCellPosition;
        GPoint cellPoint;
        RTSLayer rtsLayer;
        RTSFormInput::process(layerManager);
        associatedRtsLayer2 = ((RTSLayer)(associatedRtsLayer));
        geographicMapCellPositionArea = associatedRtsLayer2.geographicMapCellPositionAreaBase;
        geographicMapCellPosition = geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition();
        jtemp7 = this.getHashtable();
        jtemp7.put((Layer_jclinit(), Layer_ID), associatedRtsLayer);
        jtemp8 = this.getHashtable();
        jtemp8.put((UnitRTSFormInput_jclinit(), UnitRTSFormInput_DECAL_ID), ((BasicColor)((void * (*)(void *))JR_method((((JObject)(rtsPlayerLayerInterface))), "getDecalBasicColor"))((((JObject)(rtsPlayerLayerInterface))))));
        if (this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)] == CollidableDestroyableDamageableLayer_getNullInstance()) {
            this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)] = this.getInstance3(layerManager, item, geographicMapCellPosition);
        } else {
            GPoint selectedCellPoint;
            RTSLayer positionedLayer;
            JObject geographicMapCompositeInterface;
            BasicGeographicMap geographicMapInterface;
            selectedCellPoint = geographicMapCellPosition.getPoint();
            positionedLayer = ((RTSLayer)(this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)]));
            positionedLayer.setPosition(selectedCellPoint.getX(), selectedCellPoint.getY(), positionedLayer.getZP());
            geographicMapCompositeInterface = ((JObject)(positionedLayer.allBinaryGameLayerManagerP));
            geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
            positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        }
        cellPoint = geographicMapCellPosition.getMidPoint();
        rtsLayer = ((RTSLayer)(this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)]));
        rtsLayer.setPosition(cellPoint.getX() - rtsLayer.getHalfWidth(), cellPoint.getY() - rtsLayer.getHalfHeight(), rtsLayer.getZP());
        this.attemptBuild(associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, ((RTSLayer)(rtsLayer)), itemIndex);
   }
   void attemptBuild(RTSLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface, int itemIndex)
   {
      GameNotificationEventHandler jtemp9;
      AssignWaypointsUtil jtemp10;
      GameNotificationEventHandler jtemp11;
        int cost;
        Capital capital;
        StringMaker stringBuffer;
        cost = layerInterface.getCost();
        capital = ((Capital)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getCapital"))(rtsPlayerLayerInterface));
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Trying to Build: "));
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(JR_lit(" for: $"));
        stringBuffer.appendint(cost);
        stringBuffer.append(JR_lit(" with "));
        stringBuffer.appendint(capital.getTotalMoney());
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("attemptBuild"));
        if (cost <= capital.getTotalMoney()) {
            JObject advancedRTSPlayerLayerInterface;
            AdvancedPlayerOwnedRTSLayers advancedPlayerOwnedRTSLayers;
            layerInterface.construct(rtsPlayerLayerInterface);
            this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)] = CollidableDestroyableDamageableLayer_getNullInstance();
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, BuildingSound_getInstance());
            capital.removeMoney(cost);
            jtemp10 = AssignWaypointsUtil_getInstance();
            jtemp10.set_(((UnitLayer)(layerInterface)), ((AdvancedRTSGameLayer)(associatedRtsLayer)));
            layerManager.appendAt(layerInterface, (PlayersSingletonFactory_jclinit(), PlayersSingletonFactory_total));
            advancedRTSPlayerLayerInterface = ((JObject)(rtsPlayerLayerInterface));
            advancedPlayerOwnedRTSLayers = ((AdvancedPlayerOwnedRTSLayers)((void * (*)(void *))JR_method(advancedRTSPlayerLayerInterface, "getAdvancedPlayerOwnedRTSLayers"))(advancedRTSPlayerLayerInterface));
            advancedPlayerOwnedRTSLayers.addUnit(layerInterface);
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp11 = GameNotificationEventHandler_getInstance();
                jtemp11.fireEvent(this.newUnitGameNotificationEvent);
            }
        } else {
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp9 = GameNotificationEventHandler_getInstance();
                jtemp9.fireEvent(this.noMoneyGameNotificationEvent);
            }
        }
   }
};

Integer UnitRTSFormInput_DECAL_ID;

void UnitRTSFormInput_jclinit()
{
   static bool jdone = false;
      SmallIntegerSingletonFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = SmallIntegerSingletonFactory_getInstance();
    
   UnitRTSFormInput_DECAL_ID = jtemp1.getAt(23);
}


