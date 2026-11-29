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
import "LogUtil"
import "CommonStrings"
import "BasicArrayList"
import "Features"
import "InputFeatureFactory"
import "GameKeyEvent"

public class GameInput : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicArrayList gameKeyEventList;
   BasicArrayList removalGameKeyEventList;
   bool isRemoveDuplicateKeyPresses;

   void jfields_GameInput()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   GameInput jinit_GameInput_2(BasicArrayList gameKeyEventList, BasicArrayList removalGameKeyEventList)
   {
      Features jtemp1;
      InputFeatureFactory jtemp2;
      jinit_JObject_0();
      jfields_GameInput();
      {
        this.gameKeyEventList = gameKeyEventList;
        this.removalGameKeyEventList = removalGameKeyEventList;
        jtemp2 = InputFeatureFactory_getInstance();
        jtemp1 = Features_getInstance();
        this.isRemoveDuplicateKeyPresses = jtemp1.isFeature(jtemp2.REMOVE_DUPLICATE_KEY_PRESSES);
      }
      return this;
   }
   virtual void add(GameKeyEvent gameKeyEvent)
   {
        if (this.isRemoveDuplicateKeyPresses && this.gameKeyEventList.contains(gameKeyEvent)) {
            return;
        }
        if (gameKeyEvent != null) {
            this.gameKeyEventList.add(gameKeyEvent);
        } else {
            this.logUtil.putF(JR_lit("Danger Passed Null GameKeyEvent"), this, this.commonStrings.ADD);
        }
   }
   virtual void addForRemoval(GameKeyEvent gameKeyEvent)
   {
        this.removalGameKeyEventList.add(gameKeyEvent);
   }
   virtual bool isForRemoval(GameKeyEvent gameKeyEvent)
   {
        return this.removalGameKeyEventList.contains(gameKeyEvent);
   }
   virtual void clear()
   {
        this.gameKeyEventList.clear();
   }
   virtual void removeNonAIInputGameKeyEvents()
   {
      int jtemp3;
        BasicArrayList list;
        GameKeyEvent gameKeyEvent;
        list = this.gameKeyEventList;
        gameKeyEvent = null;
        index--; jtemp3 = index;
        { int index; for (index = list.size(); jtemp3 >= 0; ) {
            gameKeyEvent = ((GameKeyEvent)(list.objectArray[index]));
            if (gameKeyEvent.getSourceId() != 1) {
                list.removeAt(index);
            }
        } }
   }
   virtual void update()
   {
      int jtemp4;
        BasicArrayList removeList;
        BasicArrayList list;
        int size;
        removeList = this.removalGameKeyEventList;
        list = this.gameKeyEventList;
        size = removeList.size();
        { int index; for (index = 0; index < size; index++) {
            JObject anyType;
            anyType = removeList.objectArray[index];
            index2--; jtemp4 = index2;
            { int index2; for (index2 = list.size(); jtemp4 >= 0; ) {
                if (list.objectArray[index2] == anyType) {
                    list.removeAt(index2);
                }
            } }
        } }
        removeList.clear();
   }
   virtual BasicArrayList getRemovalGameKeyEventList()
   {
        return this.removalGameKeyEventList;
   }
   virtual BasicArrayList getGameKeyEventList()
   {
        return this.gameKeyEventList;
   }
};


void GameInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


