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
// package org.allbinary.game.ai.path
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellHistory"
import "BasicArrayList"
import "GeographicMapCellPathHistoryInfo"
import "BasicDirectionAIHelper"
import "AngleInfo"
import "GeographicMapCellPosition"
import "GeographicMapDirectionUtil"
import "Direction"
import "DirectionFactory"
import "AllBinaryLayerManager"

public class BasicAIProcessor : JObject
{
public:
   JString name;
   GeographicMapCellHistory geographicMapCellHistory;
   BasicArrayList geographicMapCellPositionBasicArrayList;
   GeographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo;
   BasicDirectionAIHelper basicAI;
   GeographicMapDirectionUtil geographicMapDirectionUtil;

   void jfields_BasicAIProcessor()
   {
    this.geographicMapDirectionUtil = GeographicMapDirectionUtil_getInstance();
   }
   BasicAIProcessor jinit_BasicAIProcessor_6(JString name, GeographicMapCellHistory geographicMapCellHistory, GeographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo, BasicArrayList chosenPathList, AngleInfo angleInfo, int seed)
   {
      jinit_JObject_0();
      jfields_BasicAIProcessor();
      {
        this.name = name;
        this.geographicMapCellHistory = geographicMapCellHistory;
        this.geographicMapCellPositionBasicArrayList = chosenPathList;
        this.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo;
        this.setName(name);
        this.setNewPath(geographicMapCellHistory, chosenPathList);
        this.basicAI = (BasicDirectionAIHelper { }).jinit_BasicDirectionAIHelper_2(this.getName(), angleInfo);
      }
      return this;
   }
   void setNewPath(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList chosenPathList)
   {
        this.setGeographicMapCellHistory(geographicMapCellHistory);
        this.geographicMapCellPositionBasicArrayList = chosenPathList;
        this.init();
   }
   virtual void init()
   {
        this.geographicMapCellPathHistoryInfo = (GeographicMapCellPathHistoryInfo { }).jinit_GeographicMapCellPathHistoryInfo_0();
        this.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition(((GeographicMapCellPosition)(this.geographicMapCellPositionBasicArrayList.get_(this.geographicMapCellPositionBasicArrayList.size() - 1))));
        this.geographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition(((GeographicMapCellPosition)(this.geographicMapCellPositionBasicArrayList.get_(this.geographicMapCellPositionBasicArrayList.size() - 1))));
        this.update();
   }
   int goTowardNextChosenOnPathPosition(GeographicMapCellPosition currentGeographicMapCellPosition)
   {
      DirectionFactory jtemp1;
        int keyDirection;
        GeographicMapCellPosition goToGeographicMapCellPosition;
        Direction geographicMapDirectionData;
        keyDirection = -1;
        goToGeographicMapCellPosition = this.geographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition();
        geographicMapDirectionData = this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition);
        jtemp1 = DirectionFactory_getInstance();
        if (geographicMapDirectionData == jtemp1.NOT_BORDERED_WITH) {
            geographicMapDirectionData = this.geographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition);
        }
        keyDirection = this.basicAI.getAIKeyPressedFromDirection(geographicMapDirectionData);
        return keyDirection;
   }
   void update()
   {
      GeographicMapCellHistory jtemp2;
        jtemp2 = this.getGeographicMapCellHistory();
        this.geographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition(jtemp2.getFirstUnvisited());
        this.geographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition(this.geographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition());
   }
   virtual int processAI(AllBinaryLayerManager myManager, GeographicMapCellPosition currentGeographicMapCellPosition)
   {
        int keyDirection;
        keyDirection = -1;
        if (this.geographicMapCellPositionBasicArrayList.contains(currentGeographicMapCellPosition)) {
            this.update();
            keyDirection = this.goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition);
            this.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition(currentGeographicMapCellPosition);
        } else {
            keyDirection = this.goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition);
        }
        return keyDirection;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual GeographicMapCellPathHistoryInfo getGeographicMapCellPathHistoryInfo()
   {
        return this.geographicMapCellPathHistoryInfo;
   }
   virtual void setGeographicMapCellPathHistoryInfo(GeographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo)
   {
        this.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo;
   }
   virtual GeographicMapCellHistory getGeographicMapCellHistory()
   {
        return this.geographicMapCellHistory;
   }
   virtual void setGeographicMapCellHistory(GeographicMapCellHistory geographicMapCellHistory)
   {
        this.geographicMapCellHistory = geographicMapCellHistory;
   }
};


void BasicAIProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


