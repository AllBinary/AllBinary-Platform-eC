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
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "Visitor"
import "VectorUtil"
import "CommandTextItem"
import "DisplayInfoSingleton"
import "ScreenInfo"
import "Command"
import "LcduiImageItem"
import "StringUtil"
import "ABCustomItem"
import "BasicColor"

public class CommandTextItemArrayFactory : JObject
{
public:
   BasicArrayList list;
   Visitor visitorInterface;

   void jfields_CommandTextItemArrayFactory()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   CommandTextItemArrayFactory jinit_CommandTextItemArrayFactory_1(Visitor visitorInterface)
   {
      jinit_JObject_0();
      jfields_CommandTextItemArrayFactory();
      {
        this.visitorInterface = visitorInterface;
      }
      return this;
   }
   virtual ABCustomItem * getInstance3(JObject vector, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      ScreenInfo jtemp1;
      ScreenInfo jtemp2;
      StringUtil jtemp3;
        VectorUtil vectorUtil;
        int size;
        CommandTextItem textItem;
        int priorityLimit;
        DisplayInfoSingleton displayInfo;
        bool isLargeEnoughDisplayForBigMenu;
        Command command;
        ABCustomItem * textItemArray;
        int size2;
        vectorUtil = VectorUtil_getInstance();
        size = vectorUtil.getSize(vector);
        this.list.clear();
        textItem = null;
        priorityLimit = 7;
        displayInfo = DisplayInfoSingleton_getInstance();
        jtemp1 = ScreenInfo_getInstance();
        jtemp2 = ScreenInfo_getInstance();
        isLargeEnoughDisplayForBigMenu = (displayInfo.isPortrait() && displayInfo.getLastHeight() >= jtemp1.MEDIUM_WIDTH) || (!displayInfo.isPortrait() && displayInfo.getLastWidth() >= jtemp2.MEDIUM_WIDTH);
        if (!isLargeEnoughDisplayForBigMenu && size > 3) {
            priorityLimit = 3;
        }
        command = null;
        { int index; for (index = 0; index < size; index++) {
            command = ((Command)(vectorUtil.elementAt(vector, index)));
            if (command.getPriority_0() < priorityLimit) {
                Boolean aBoolean;
                aBoolean = ((Boolean)(this.visitorInterface.visit(command)));
                if (aBoolean.booleanValue()) {
                    jtemp3 = StringUtil_getInstance();
                    textItem = (CommandTextItem { }).jinit_CommandTextItem_5(command, (LcduiImageItem_jclinit(), LcduiImageItem_LAYOUT_DEFAULT), jtemp3.EMPTY_STRING, backgroundBasicColor, foregroundBasicColor);
                    this.list.add(textItem);
                }
            }
        } }
        textItemArray = ((ABCustomItem *) JR_newArray(sizeof(ABCustomItem), this.list.size()));
        size2 = JR_len(textItemArray);
        { int index; for (index = 0; index < size2; index++) {
            textItemArray[JR_index((void *)(textItemArray), index)] = ((ABCustomItem)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
        } }
        return textItemArray;
   }
};


void CommandTextItemArrayFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


