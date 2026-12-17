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
import "GameInputMapping"
import "GameKeyFactory"
import "GameKey"
import "BasicColorFactory"
import "BasicColor"
import "PlatformInputMappingFactory"
import "PersistentInputMapping"
import "StringMaker"
import "BasicArrayList"
import "Input"
import "CommonSeps"

public class BasicInputMappingHelpPaintable : HelpPaintable
{
public:
   GameInputMapping * gameInputMappingArray;
   GameKey NONE;

   void jfields_BasicInputMappingHelpPaintable()
   {
      GameKeyFactory jtemp1;
    jtemp1 = GameKeyFactory_getInstance();
    this.NONE = jtemp1.NONE;
   }
   BasicInputMappingHelpPaintable jinit_BasicInputMappingHelpPaintable_2(GameInputMapping * gameInputMappingArray, BasicColor basicColor)
   {
      BasicColorFactory jtemp2;
      {
        jtemp2 = BasicColorFactory_getInstance();
        jinit_HelpPaintable_3(JR_lit("Help Screen"), jtemp2.BLACK, basicColor);
        jfields_BasicInputMappingHelpPaintable();
        this.gameInputMappingArray = gameInputMappingArray;
        this.update(this.NONE, this.NONE);
      }
      return this;
   }
   virtual void update(GameKey selectedGameKey, Input selectedInput)
   {
      PlatformInputMappingFactory jtemp3;
      InputToGameKeyMapping jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
        PersistentInputMapping gameKeyMapping;
        JString EQUAL;
        StringMaker stringMaker;
        int size;
        JString * keyInfo;
        GameInputMapping gameInputMapping;
        GameKey gameKey;
        BasicArrayList list;
        jtemp3 = PlatformInputMappingFactory_getInstance();
        gameKeyMapping = jtemp3.getPersistentInputMappingInstance();
        EQUAL = JR_lit(" = ");
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        size = JR_len(this.gameInputMappingArray);
        keyInfo = ((JString *) JR_newArray(sizeof(JString), size));
        gameInputMapping = null;
        gameKey = null;
        list = null;
        { int index; for (index = 0; index < size; index++) {
            gameInputMapping = this.gameInputMappingArray[JR_index((void *)(this.gameInputMappingArray), index)];
            gameKey = gameInputMapping.getGameKey();
            jtemp4 = gameKeyMapping.getInputMapping();
            list = jtemp4.getMappedInput(gameKey);
            stringMaker.delete_(0, stringMaker.length());
            jtemp7 = stringMaker.append(gameInputMapping.getName());
            jtemp6 = jtemp7.append(EQUAL);
            jtemp5 = jtemp6.append(this.get_(list));
            keyInfo[JR_index((void *)(keyInfo), index)] = jtemp5.toString();
        } }
        HelpPaintable::setInputInfoP((void *)(keyInfo));
   }
   JString get_(BasicArrayList keyList)
   {
      StringMaker jtemp8;
        CommonSeps commonSeps;
        StringMaker stringBuffer;
        JString AND;
        Input key;
        int size;
        commonSeps = CommonSeps_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        AND = JR_lit("and ");
        key = null;
        size = keyList.size();
        { int index; for (index = 0; index < size; index++) {
            key = ((Input)(keyList.objectArray[JR_index((void *)(keyList.objectArray), index)]));
            stringBuffer.append(key.getName());
            if (index + 1 < keyList.size()) {
                if (keyList.size() == 2) {
                    jtemp8 = stringBuffer.append(commonSeps.SPACE);
                    jtemp8.append(AND);
                } else {
                    if (index + 2 == keyList.size()) {
                        stringBuffer.append(commonSeps.COMMA_SEP);
                        stringBuffer.append(AND);
                    } else {
                        stringBuffer.append(commonSeps.COMMA_SEP);
                    }
                }
            }
        } }
        return stringBuffer.toString();
   }
};


void BasicInputMappingHelpPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


