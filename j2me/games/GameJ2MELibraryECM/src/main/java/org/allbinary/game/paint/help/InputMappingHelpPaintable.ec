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
// package org.allbinary.game.paint.help
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HelpPaintable"
import "LogUtil"
import "CommonStrings"
import "CommonSeps"
import "StringUtil"
import "BasicColorFactory"
import "GameKeyFactory"
import "GameKey"
import "GameInputMapping"
import "BasicArrayList"
import "BasicColorUtil"
import "BasicColor"
import "UpdateMyFontProperties"
import "Font"
import "StringMaker"
import "Input"
import "Graphics"
import "CommonLabels"
import "PlatformInputMappingFactory"
import "PersistentInputMapping"

public class InputMappingHelpPaintable : HelpPaintable
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CommonSeps commonSeps;
   StringUtil stringUtil;
   BasicColorFactory basicColorFactory;
   GameKey NONE;
   JString EMPTY_STRING;
   GameInputMapping * gameInputMappingArray;
   BasicArrayList * keyMappingArray;
   BasicColor * actionBasicColor;
   BasicColor * * inputBasicColorArray;
   BasicColor selectedBasicColor;
   UpdateMyFontProperties updateMyFontProperties;

   void jfields_InputMappingHelpPaintable()
   {
      GameKeyFactory jtemp1;
      StringUtil jtemp2;
      BasicColorUtil jtemp3;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.stringUtil = StringUtil_getInstance();
    this.basicColorFactory = BasicColorFactory_getInstance();
    jtemp1 = GameKeyFactory_getInstance();
    this.NONE = jtemp1.NONE;
    jtemp2 = StringUtil_getInstance();
    this.EMPTY_STRING = jtemp2.EMPTY_STRING;
    this.keyMappingArray = ((BasicArrayList *) JR_newArray(sizeof(BasicArrayList), 0));
    jtemp3 = BasicColorUtil_getInstance();
    this.actionBasicColor = jtemp3.ZERO_ARRAY;
    this.inputBasicColorArray = ((BasicColor * *) JR_newArray2(sizeof(BasicColor), 2, 0, 0));
    this.updateMyFontProperties = (UpdateMyFontProperties { }).jinit_UpdateMyFontProperties_0();
   }
   InputMappingHelpPaintable jinit_InputMappingHelpPaintable_3(GameInputMapping * gameInputMappingArray, BasicColor backgroundBasicColor, BasicColor basicColor)
   {
      {
        jinit_HelpPaintable_3(JR_lit("Input Mapping"), backgroundBasicColor, basicColor);
        jfields_InputMappingHelpPaintable();
        this.gameInputMappingArray = gameInputMappingArray;
        this.update(this.NONE, this.NONE);
        if (backgroundBasicColor == this.basicColorFactory.WHITE || basicColor == this.basicColorFactory.WHITE) {
            this.selectedBasicColor = this.basicColorFactory.RED;
        } else {
            this.selectedBasicColor = this.basicColorFactory.WHITE;
        }
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        Font font;
        UpdateMyFontProperties updateMyFontProperties;
        StringMaker stringMaker;
        JString * inputInfo;
        int size;
        BasicArrayList list;
        JString keyMappings;
        JString actionString;
        Input input;
        int size2;
        font = graphics.getFont_0();
        updateMyFontProperties = (UpdateMyFontProperties { }).jinit_UpdateMyFontProperties_0();
        updateMyFontProperties.charHeight = font.getHeight_0();
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        inputInfo = this.inputInfo;
        size = JR_len(inputInfo);
        updateMyFontProperties.actionStringArray = ((JString *) JR_newArray(sizeof(JString), size));
        updateMyFontProperties.keymappingBeginWidthArray = ((int *) JR_newArray(sizeof(int), size));
        updateMyFontProperties.actionStringDeltaXArray = ((int *) JR_newArray(sizeof(int), size));
        updateMyFontProperties.inputDeltaXArray = ((int * *) JR_newArray2(sizeof(int), 2, size, 0));
        updateMyFontProperties.sepArray = ((JString * *) JR_newArray2(sizeof(JString), 2, size, 0));
        updateMyFontProperties.sepWidthArray = ((int * *) JR_newArray2(sizeof(int), 2, size, 0));
        list = null;
        keyMappings = null;
        actionString = null;
        input = null;
        size2 = 0;
        { int index; for (index = 0; index < size; index++) {
            list = this.keyMappingArray[JR_index((void *)(this.keyMappingArray), index)];
            keyMappings = this.get_(list);
            stringMaker.delete_(0, stringMaker.length());
            jtemp7 = stringMaker.append(inputInfo[JR_index((void *)(inputInfo), index)]);
            jtemp6 = jtemp7.append(this.commonSeps.COLON);
            jtemp5 = jtemp6.append(this.commonSeps.SPACE);
            jtemp4 = jtemp5.append(this.commonSeps.SPACE);
            actionString = jtemp4.toString();
            updateMyFontProperties.actionStringArray[JR_index((void *)(updateMyFontProperties.actionStringArray), index)] = actionString;
            stringMaker.delete_(0, stringMaker.length());
            jtemp9 = stringMaker.append(updateMyFontProperties.actionStringArray[JR_index((void *)(updateMyFontProperties.actionStringArray), index)]);
            jtemp8 = jtemp9.append(keyMappings);
            updateMyFontProperties.keymappingBeginWidthArray[JR_index((void *)(updateMyFontProperties.keymappingBeginWidthArray), index)] = (font.stringWidth_1_String(jtemp8.toString()) >> 1);
            updateMyFontProperties.actionStringDeltaXArray[JR_index((void *)(updateMyFontProperties.actionStringDeltaXArray), index)] = font.stringWidth_1_String(actionString);
            size2 = list.size();
            updateMyFontProperties.inputDeltaXArray[JR_index((void *)(updateMyFontProperties.inputDeltaXArray), index)] = ((int *) JR_newArray(sizeof(int), size2));
            updateMyFontProperties.sepArray[JR_index((void *)(updateMyFontProperties.sepArray), index)] = ((JString *) JR_newArray(sizeof(JString), size2));
            updateMyFontProperties.sepWidthArray[JR_index((void *)(updateMyFontProperties.sepWidthArray), index)] = ((int *) JR_newArray(sizeof(int), size2));
            { int index2; for (index2 = 0; index2 < size2; index2++) {
                input = ((Input)(list.objectArray[JR_index((void *)(list.objectArray), index2)]));
                updateMyFontProperties.inputDeltaXArray[JR_index((void *)(updateMyFontProperties.inputDeltaXArray), index)][index2] = font.stringWidth_1_String(input.getName());
                updateMyFontProperties.sepArray[JR_index((void *)(updateMyFontProperties.sepArray), index)][index2] = this.EMPTY_STRING;
                if (index2 + 1 < list.size()) {
                    if (list.size() == 2) {
                        updateMyFontProperties.sepArray[JR_index((void *)(updateMyFontProperties.sepArray), index)][index2] = (InputMappingHelpPaintable_jclinit(), InputMappingHelpPaintable_AND);
                    } else {
                        if (index2 + 2 == list.size()) {
                            updateMyFontProperties.sepArray[JR_index((void *)(updateMyFontProperties.sepArray), index)][index2] = (InputMappingHelpPaintable_jclinit(), InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_AND);
                        } else {
                            updateMyFontProperties.sepArray[JR_index((void *)(updateMyFontProperties.sepArray), index)][index2] = (InputMappingHelpPaintable_jclinit(), InputMappingHelpPaintable_SEP);
                        }
                    }
                }
                if (updateMyFontProperties.sepArray[JR_index((void *)(updateMyFontProperties.sepArray), index)][index2] != this.EMPTY_STRING) {
                    updateMyFontProperties.sepWidthArray[JR_index((void *)(updateMyFontProperties.sepWidthArray), index)][index2] = font.stringWidth_1_String(updateMyFontProperties.sepArray[JR_index((void *)(updateMyFontProperties.sepArray), index)][index2]);
                }
            } }
        } }
        this.updateMyFontProperties = updateMyFontProperties;
        HelpPaintable::updateMeasurement(graphics);
   }
   virtual void update(GameKey selectedGameKey, Input selectedInput)
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      CommonLabels jtemp15;
      PlatformInputMappingFactory jtemp16;
      InputToGameKeyMapping jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
        StringMaker stringMaker;
        PersistentInputMapping gameKeyMapping;
        int size;
        JString * keyInfo;
        BasicArrayList * keyMappingArray;
        BasicColor * actionBasicColor;
        BasicColor * * inputBasicColorArray;
        GameInputMapping gameInputMapping;
        GameKey gameKey;
        BasicArrayList list;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        jtemp15 = CommonLabels_getInstance();
        jtemp14 = stringMaker.append(jtemp15.START_LABEL);
        jtemp13 = jtemp14.append(JR_lit("selected GameKey: "));
        jtemp12 = jtemp13.append(this.stringUtil.toString1(selectedGameKey));
        jtemp11 = jtemp12.append(JR_lit(" Input: "));
        jtemp10 = jtemp11.append(this.stringUtil.toString1(selectedInput));
        this.logUtil.putF(jtemp10.toString(), this, this.commonStrings.UPDATE);
        jtemp16 = PlatformInputMappingFactory_getInstance();
        gameKeyMapping = jtemp16.getPersistentInputMappingInstance();
        size = JR_len(this.gameInputMappingArray);
        keyInfo = ((JString *) JR_newArray(sizeof(JString), size));
        keyMappingArray = ((BasicArrayList *) JR_newArray(sizeof(BasicArrayList), size));
        actionBasicColor = ((BasicColor *) JR_newArray(sizeof(BasicColor), size));
        inputBasicColorArray = ((BasicColor * *) JR_newArray(sizeof(BasicColor *), size));
        gameInputMapping = null;
        gameKey = null;
        list = null;
        { int index; for (index = 0; index < size; index++) {
            int size2;
            gameInputMapping = this.gameInputMappingArray[JR_index((void *)(this.gameInputMappingArray), index)];
            gameKey = gameInputMapping.getGameKey();
            jtemp17 = gameKeyMapping.getInputMapping();
            list = jtemp17.getMappedInput(gameKey);
            size2 = list.size();
            inputBasicColorArray[JR_index((void *)(inputBasicColorArray), index)] = ((BasicColor *) JR_newArray(sizeof(BasicColor), size2));
            { int index2; for (index2 = 0; index2 < size2; index2++) {
                inputBasicColorArray[JR_index((void *)(inputBasicColorArray), index)][index2] = this.basicColor;
            } }
            if (gameKey == selectedGameKey) {
                int indexOfSelectedInput;
                stringMaker.delete_(0, stringMaker.length());
                jtemp19 = stringMaker.append(JR_lit("Found: selected GameKey: "));
                jtemp18 = jtemp19.append(this.stringUtil.toString1(selectedGameKey));
                this.logUtil.putF(jtemp18.toString(), this, this.commonStrings.UPDATE);
                actionBasicColor[JR_index((void *)(actionBasicColor), index)] = this.selectedBasicColor;
                indexOfSelectedInput = list.indexOf(selectedInput);
                if (indexOfSelectedInput >= 0) {
                    stringMaker.delete_(0, stringMaker.length());
                    jtemp21 = stringMaker.append(JR_lit("Found: selected Input: "));
                    jtemp20 = jtemp21.append(this.stringUtil.toString1(selectedInput));
                    this.logUtil.putF(jtemp20.toString(), this, this.commonStrings.UPDATE);
                    inputBasicColorArray[JR_index((void *)(inputBasicColorArray), index)][indexOfSelectedInput] = this.selectedBasicColor;
                }
            } else {
                actionBasicColor[JR_index((void *)(actionBasicColor), index)] = this.basicColor;
            }
            keyInfo[JR_index((void *)(keyInfo), index)] = gameInputMapping.getName();
            keyMappingArray[JR_index((void *)(keyMappingArray), index)] = list;
        } }
        this.keyMappingArray = keyMappingArray;
        this.actionBasicColor = actionBasicColor;
        this.inputBasicColorArray = inputBasicColorArray;
        HelpPaintable::setInputInfoP((void *)(keyInfo));
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   JString get_(BasicArrayList keyList)
   {
        StringMaker stringBuffer;
        Input key;
        int size;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        key = null;
        size = keyList.size();
        { int index; for (index = 0; index < size; index++) {
            key = ((Input)(keyList.objectArray[JR_index((void *)(keyList.objectArray), index)]));
            stringBuffer.append(key.getName());
            if (index + 1 < keyList.size()) {
                if (keyList.size() == 2) {
                    stringBuffer.append((InputMappingHelpPaintable_jclinit(), InputMappingHelpPaintable_AND));
                } else {
                    if (index + 2 == keyList.size()) {
                        stringBuffer.append((InputMappingHelpPaintable_jclinit(), InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_AND));
                    } else {
                        stringBuffer.append((InputMappingHelpPaintable_jclinit(), InputMappingHelpPaintable_SEP));
                    }
                }
            }
        } }
        return stringBuffer.toString();
   }
   virtual void paint(Graphics graphics)
   {
      BasicColor jtemp22;
      BasicColor jtemp23;
        int halfWidth;
        JString * inputInfo;
        int size;
        int y;
        int deltaX;
        int size2;
        JString actionString;
        Input input;
        BasicArrayList list;
        JString sep;
        int beginWidth;
        this.myFontProcessor.process(graphics);
        halfWidth = this.displayInfo.getLastHalfWidth();
        graphics.setColor_1_int(this.basicColor.intValue());
        graphics.drawString_4_Stringintintint(this.title, halfWidth - this.titleBeginWidth, this.updateMyFontProperties.charHeight, this.anchor);
        inputInfo = this.inputInfo;
        size = JR_len(inputInfo);
        y = 0;
        deltaX = 0;
        size2 = 0;
        actionString = null;
        input = null;
        list = null;
        sep = null;
        beginWidth = 0;
        { int index; for (index = 0; index < size; index++) {
            y = (index + 3) * this.updateMyFontProperties.charHeight;
            deltaX = 0;
            list = this.keyMappingArray[JR_index((void *)(this.keyMappingArray), index)];
            size2 = list.size();
            beginWidth = this.updateMyFontProperties.keymappingBeginWidthArray[JR_index((void *)(this.updateMyFontProperties.keymappingBeginWidthArray), index)];
            jtemp22 = this.actionBasicColor[JR_index((void *)(this.actionBasicColor), index)];
            graphics.setColor_1_int(jtemp22.intValue());
            actionString = this.updateMyFontProperties.actionStringArray[JR_index((void *)(this.updateMyFontProperties.actionStringArray), index)];
            graphics.drawString_4_Stringintintint(actionString, halfWidth - beginWidth + deltaX, y, this.anchor);
            deltaX += this.updateMyFontProperties.actionStringDeltaXArray[JR_index((void *)(this.updateMyFontProperties.actionStringDeltaXArray), index)];
            { int index2; for (index2 = 0; index2 < size2; index2++) {
                input = ((Input)(list.objectArray[JR_index((void *)(list.objectArray), index2)]));
                jtemp23 = this.inputBasicColorArray[JR_index((void *)(this.inputBasicColorArray), index)][index2];
                graphics.setColor_1_int(jtemp23.intValue());
                graphics.drawString_4_Stringintintint(input.getName(), halfWidth - beginWidth + deltaX, y, this.anchor);
                deltaX += this.updateMyFontProperties.inputDeltaXArray[JR_index((void *)(this.updateMyFontProperties.inputDeltaXArray), index)][index2];
                sep = this.updateMyFontProperties.sepArray[JR_index((void *)(this.updateMyFontProperties.sepArray), index)][index2];
                graphics.setColor_1_int(this.basicColor.intValue());
                graphics.drawString_4_Stringintintint(sep, halfWidth - beginWidth + deltaX, y, this.anchor);
                deltaX += this.updateMyFontProperties.sepWidthArray[JR_index((void *)(this.updateMyFontProperties.sepWidthArray), index)][index2];
            } }
        } }
   }
};

JString InputMappingHelpPaintable_AND;
JString InputMappingHelpPaintable_SEP;
JString InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_AND;

void InputMappingHelpPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputMappingHelpPaintable_AND = JR_lit(" and ");
   
   InputMappingHelpPaintable_SEP = JR_lit(", ");
   
   InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_AND = JR_lit(", and ");
}


