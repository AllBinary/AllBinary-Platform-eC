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
// package org.allbinary.game.ag.ai.scroller
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicAI"
import "BasePatrolAI"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"
import "GroupLayerManagerListener"
import "BasicGroupFactory"
import "BasicArrayList"
import "WeaponLayer"
import "Canvas"
import "AllBinaryLayerManager"
import "MathUtil"

public class FlockingAI : BasicAI
{
public:
   int allowedDistance;
   FlockingAI jinit_FlockingAI_3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        Integer allowedDistance;
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        allowedDistance = ((Integer)(hashtable.get_((BasePatrolAI_jclinit(), BasePatrolAI_MAX_DISTANCE))));
        this.allowedDistance = allowedDistance.intValue();
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      BasicGroupFactory jtemp1;
        int maxDistance;
        AllBinaryLayer farAllbinaryLayer;
        GroupLayerManagerListener groupLayerManagerListener;
        BasicArrayList list;
        int size;
        AllBinaryLayer allBinaryLayer;
        AllBinaryLayer ownerLayerInterface;
        maxDistance = 0;
        farAllbinaryLayer = (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
        groupLayerManagerListener = GroupLayerManagerListener_getInstance();
        jtemp1 = BasicGroupFactory_getInstance();
        list = groupLayerManagerListener.getList(jtemp1.ENEMY);
        size = list.size();
        allBinaryLayer = null;
        ownerLayerInterface = null;
        { int index; for (index = 0; index < size; index++) {
            allBinaryLayer = ((AllBinaryLayer)(list.get_(index)));
            if (allBinaryLayer.getType() != WeaponLayer_getStaticType()) {
                int distance;
                distance = this.getXYDistance(allBinaryLayer);
                if (distance > maxDistance) {
                    maxDistance = distance;
                    farAllbinaryLayer = allBinaryLayer;
                    if (distance > this.allowedDistance) {
                        break;
                    }
                }
            }
        } }
        if (maxDistance > this.allowedDistance) {
            if (farAllbinaryLayer != (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER)) {
                ownerLayerInterface = this.getOwnerLayerInterface();
                if (farAllbinaryLayer.getXP() < ownerLayerInterface.getXP()) {
                    this.processKeyAI((Canvas_jclinit(), Canvas_LEFT));
                } else if (farAllbinaryLayer.getXP() > ownerLayerInterface.getXP()) {
                    this.processKeyAI((Canvas_jclinit(), Canvas_RIGHT));
                } else if (farAllbinaryLayer.getYP() > ownerLayerInterface.getYP()) {
                    this.processKeyAI((Canvas_jclinit(), Canvas_UP));
                } else if (farAllbinaryLayer.getYP() < ownerLayerInterface.getYP()) {
                    this.processKeyAI((Canvas_jclinit(), Canvas_DOWN));
                }
            }
        }
   }
   int getXYDistance(AllBinaryLayer allBinaryLayer)
   {
        AllBinaryLayer ownerLayerInterface;
        int xTotalDistance;
        int yTotalDistance;
        MathUtil mathUtil;
        int totalDistance;
        ownerLayerInterface = this.getOwnerLayerInterface();
        xTotalDistance = (allBinaryLayer.getXP() + allBinaryLayer.getHalfWidth()) - (ownerLayerInterface.getXP() + ownerLayerInterface.getHalfWidth());
        yTotalDistance = (allBinaryLayer.getYP() + allBinaryLayer.getHalfHeight()) - (ownerLayerInterface.getYP() + ownerLayerInterface.getHalfHeight());
        mathUtil = MathUtil_getInstance();
        totalDistance = mathUtil.abs(xTotalDistance) + mathUtil.abs(yTotalDistance);
        return totalDistance;
   }
};


void FlockingAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


