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
import "CollidableRTSBehavior"
import "LayerPartialCellPositionsUtil"
import "AdvancedRTSGameLayer"
import "UnitLayer"
import "CollidableCompositeLayer"
import "SteeringVisitor"
import "LogUtil"
import "NullUtil"
import "BooleanFactory"
import "CommonStrings"
import "AngleInfo"
import "GameKeyEventFactory"
import "Canvas"
import "BasicArrayList"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "DropCellPositionHistory"
import "TiledLayerUtil"
import "AllBinaryTiledLayer"

public class CollidableUnitBehavior : CollidableRTSBehavior
{
public:
   LayerPartialCellPositionsUtil layerPartialCellPositionsUtil;
   CollidableUnitBehavior_SimpleSteeringVisitor simpleSteeringVisitor;

   void jfields_CollidableUnitBehavior()
   {
    this.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil_getInstance();
    this.simpleSteeringVisitor = (CollidableUnitBehavior_SimpleSteeringVisitor { jouter_CollidableUnitBehavior_SimpleSteeringVisitor = this }).jinit_CollidableUnitBehavior_SimpleSteeringVisitor_0();
   }
   CollidableUnitBehavior jinit_CollidableUnitBehavior_1(bool collidable)
   {
      {
        jinit_CollidableRTSBehavior_1(collidable);
        jfields_CollidableUnitBehavior();
      }
      return this;
   }
   virtual void collideNone(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
   {
        AdvancedRTSGameLayer rtsLayer;
        this.chase(ownerLayer, collidableInterfaceCompositeInterface);
        rtsLayer = ((AdvancedRTSGameLayer)(collidableInterfaceCompositeInterface));
        if (rtsLayer.getType() == UnitLayer_getStaticType()) {
            this.collideUnit(ownerLayer, ((UnitLayer)(rtsLayer)));
        }
   }
   bool steer(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
   {
      RotationAnimation jtemp8;
      RotationAnimation jtemp9;
      BasicArrayList jtemp10;
      GameKeyEventFactory jtemp11;
        UnitLayer ownerUnitLayer;
        UnitLayer unitLayer;
        AngleInfo angleInfo2;
        AngleInfo angleInfo;
        int angle;
        ownerUnitLayer = ((UnitLayer)(ownerLayer));
        unitLayer = ((UnitLayer)(collidableInterfaceCompositeInterface));
        jtemp8 = unitLayer.getRotationAnimationInterface();
        angleInfo2 = jtemp8.getAngleInfoP();
        jtemp9 = ownerUnitLayer.getRotationAnimationInterface();
        angleInfo = jtemp9.getAngleInfoP();
        angle = angleInfo.getAngle() - angleInfo2.getAngle();
        if (angle < 90 || angle > 270) {
            return true;
        } else if (angle >= 90 || angle <= 270) {
            jtemp11 = GameKeyEventFactory_getInstance();
            jtemp10 = ownerUnitLayer.getGameKeyEventList();
            jtemp10.add(jtemp11.getInstanceForKey(ownerUnitLayer, (Canvas_jclinit(), Canvas_RIGHT)));
            return false;
        }
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("Error")));
   }
   void chase(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
   {
      BasicArrayList jtemp12;
      BasicArrayList jtemp13;
      UnitWaypointBehavior jtemp14;
        AdvancedRTSGameLayer rtsLayer;
        rtsLayer = ((AdvancedRTSGameLayer)(collidableInterfaceCompositeInterface));
        if (rtsLayer.getType() == UnitLayer_getStaticType()) {
            UnitLayer ownerUnitLayer;
            BasicArrayList list;
            jtemp12 = this.simpleSteeringVisitor.getList();
            if (!jtemp12.contains(collidableInterfaceCompositeInterface)) {
                jtemp13 = this.simpleSteeringVisitor.getList();
                jtemp13.add(collidableInterfaceCompositeInterface);
            }
            ownerUnitLayer = ((UnitLayer)(ownerLayer));
            jtemp14 = ownerUnitLayer.getUnitWaypointBehavior();
            list = jtemp14.getSteeringVisitorList();
            if (!list.contains(this.simpleSteeringVisitor)) {
                list.add(this.simpleSteeringVisitor);
            }
        }
   }
   virtual void collideUnit(CollidableCompositeLayer ownerLayer, UnitLayer unitLayer)
   {
        UnitLayer ownerUnitLayer;
        BasicArrayList partialPositionList;
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        BasicGeographicMap basicGeographicMap;
        DropCellPositionHistory dropCellPositionHistory;
        TiledLayerUtil tiledLayerUtil;
        AllBinaryTiledLayer tiledLayer;
        ownerUnitLayer = ((UnitLayer)(ownerLayer));
        partialPositionList = UnitLayer_getPartialpositionlist();
        geographicMapCompositeInterface = ((JObject)(ownerUnitLayer.allBinaryGameLayerManagerP));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        basicGeographicMap = geographicMapInterface;
        dropCellPositionHistory = DropCellPositionHistory_getInstance();
        tiledLayerUtil = TiledLayerUtil_getInstance();
        tiledLayer = basicGeographicMap.getAllBinaryTiledLayer();
        if (ownerLayer.getXP() < unitLayer.getXP() && ownerLayer.getX2() > unitLayer.getXP()) {
            int diff;
            diff = ownerLayer.getWidth() + 1;
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, -diff, 0, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x;
                int y;
                x = unitLayer.getXP() - diff;
                y = ownerLayer.getYP();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight());
                ownerLayer.setPosition(x, y, ownerLayer.getZP());
            }
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, diff, 0, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x;
                int y;
                x = unitLayer.getXP() + diff;
                y = unitLayer.getYP();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight());
                unitLayer.setPosition(x, y, unitLayer.getZP());
            }
        }
        if (ownerLayer.getYP() < unitLayer.getYP() && ownerLayer.getY2() > unitLayer.getYP()) {
            int diff;
            diff = ownerLayer.getHeight() + 1;
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, 0, -diff, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x;
                int y;
                x = ownerLayer.getXP();
                y = unitLayer.getYP() - diff;
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight());
                ownerLayer.setPosition(x, y, ownerLayer.getZP());
            }
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, 0, diff, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x;
                int y;
                x = unitLayer.getXP();
                y = unitLayer.getYP() + diff;
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight());
                unitLayer.setPosition(x, y, unitLayer.getZP());
            }
        }
   }
};


void CollidableUnitBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class CollidableUnitBehavior_SimpleSteeringVisitor : SteeringVisitor
{
public:
   CollidableUnitBehavior jouter_CollidableUnitBehavior_SimpleSteeringVisitor;

   CollidableUnitBehavior_SimpleSteeringVisitor jinit_CollidableUnitBehavior_SimpleSteeringVisitor_0()
   {
      jinit_SteeringVisitor_0();
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
      BasicArrayList jtemp1;
      BasicArrayList jtemp2;
      BasicArrayList jtemp3;
      NullUtil jtemp4;
      BooleanFactory jtemp5;
      NullUtil jtemp6;
      NullUtil jtemp7;
            LogUtil logUtil;
            logUtil = LogUtil_getInstance();
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                CollidableCompositeLayer ownerLayer;
                ownerLayer = ((CollidableCompositeLayer)(anyType));
                jtemp1 = this.getList();
                if (jtemp1.size() > 0) {
                    CollidableCompositeLayer allbinaryLayer;
                    bool clear;
                    jtemp2 = this.getList();
                    allbinaryLayer = ((CollidableCompositeLayer)(jtemp2.get_(0)));
                    clear = this.jouter_CollidableUnitBehavior_SimpleSteeringVisitor.steer(ownerLayer, allbinaryLayer);
                    if (clear) {
                        jtemp3 = this.getList();
                        jtemp3.clear();
                        jtemp4 = NullUtil_getInstance();
                        { JObject jreturnValue = jtemp4.NULL_OBJECT; JR_pop(&jtry1); return jreturnValue; }
                    }
                    jtemp5 = BooleanFactory_getInstance();
                    { JObject jreturnValue = jtemp5.TRUE; JR_pop(&jtry1); return jreturnValue; }
                }
                jtemp6 = NullUtil_getInstance();
                { JObject jreturnValue = jtemp6.NULL_OBJECT; JR_pop(&jtry1); return jreturnValue; }
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, JR_lit("visit"), e);
                jtemp7 = NullUtil_getInstance();
                return jtemp7.NULL_OBJECT;
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
   }
};


void CollidableUnitBehavior_SimpleSteeringVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


