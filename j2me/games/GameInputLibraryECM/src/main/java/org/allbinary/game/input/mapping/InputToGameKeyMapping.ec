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
// package org.allbinary.game.input.mapping
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputMapping"
import "NullUtil"
import "GameKeyFactory"
import "GameKey"
import "InputFactory"
import "Input"
import "BasicArrayList"
import "StringMaker"
import "CommonLabels"
import "StringUtil"
import "BasicArrayListD"
import "PreLogUtil"
import "CommonSeps"
import "Canvas"

public class InputToGameKeyMapping : InputMapping
{
public:
   GameKeyFactory gameKeyFactory;
   GameKey * mappedGameKeys;
   GameKey * platformToGameKeyMapping;
   GameKey * negativePlatformToGameKeyMapping;

   void jfields_InputToGameKeyMapping()
   {
      InputFactory jtemp3;
    this.gameKeyFactory = GameKeyFactory_getInstance();
    this.mappedGameKeys = ((GameKey *) JR_arrayOfRef(4, this.gameKeyFactory.UP, this.gameKeyFactory.DOWN, this.gameKeyFactory.LEFT, this.gameKeyFactory.RIGHT));
    jtemp3 = InputFactory_getInstance();
    this.platformToGameKeyMapping = ((GameKey *) JR_newArray(sizeof(GameKey), jtemp3.MAX));
    this.negativePlatformToGameKeyMapping = ((GameKey *) JR_newArray(sizeof(GameKey), 0));
   }
   InputToGameKeyMapping jinit_InputToGameKeyMapping_0()
   {
      jinit_InputMapping_0();
      jfields_InputToGameKeyMapping();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.clear();
      }
      return this;
   }
   void clear()
   {
        { int index; for (index = JR_len(this.platformToGameKeyMapping) - 1; index >= 0; index--) {
            this.platformToGameKeyMapping[JR_index((void *)(this.platformToGameKeyMapping), index)] = this.gameKeyFactory.NONE;
        } }
   }
   virtual void removeAll()
   {
        InputMapping::removeAll();
        this.clear();
   }
   virtual void addMapping(InputToGameKeyMapping inputToGameKeyMapping)
   {
        { int index; for (index = inputToGameKeyMapping.getMaxMappable() - 1; index >= 0; index--) {
            Input input;
            input = inputToGameKeyMapping.getInstance1(index);
            if (input != this.gameKeyFactory.NONE) {
                this.addAll(input, inputToGameKeyMapping.getMappedInput(input));
            }
        } }
   }
   void addAll(Input input, BasicArrayList list)
   {
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            Input mappedToInput;
            mappedToInput = ((Input)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            this.add(input, mappedToInput);
        } }
   }
   virtual void add(Input input, Input mappedToInput)
   {
        InputMapping::add(input, mappedToInput);
        this.set_(input, mappedToInput);
   }
   virtual void remove(Input input, Input mappedToInput)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      CommonLabels jtemp9;
      StringUtil jtemp10;
      StringUtil jtemp11;
        jtemp9 = CommonLabels_getInstance();
        jtemp10 = StringUtil_getInstance();
        jtemp8 = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = jtemp8.append(jtemp9.START_LABEL);
        jtemp11 = StringUtil_getInstance();
        jtemp6 = jtemp7.append(jtemp10.toString1(input));
        jtemp5 = jtemp6.append(JR_lit(" == "));
        jtemp4 = jtemp5.append(jtemp11.toString1(mappedToInput));
        this.logUtil.putF(jtemp4.toString(), this, JR_lit("InputToGameKeyMapping::remove"));
        InputMapping::remove(input, mappedToInput);
        this.set_(input, this.gameKeyFactory.NONE);
   }
   void set_(Input input, Input mappedToInput)
   {
        int id;
        id = mappedToInput.getId();
        if (id >= 0 && id < JR_len(this.platformToGameKeyMapping)) {
            this.platformToGameKeyMapping[JR_index((void *)(this.platformToGameKeyMapping), id)] = ((GameKey)(input));
        }
   }
   virtual int getMaxMappable()
   {
        return JR_len(this.platformToGameKeyMapping);
   }
   virtual BasicArrayList getReverseInstance(int id)
   {
      GameKey jtemp12;
        BasicArrayList list;
        InputFactory inputFactory;
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        inputFactory = InputFactory_getInstance();
        { int index; for (index = 0; index < JR_len(this.platformToGameKeyMapping); index++) {
            jtemp12 = this.platformToGameKeyMapping[JR_index((void *)(this.platformToGameKeyMapping), index)];
            if (jtemp12.getId() == id) {
                Input input;
                input = inputFactory.getInstanceById(index);
                if (input != null) {
                    list.add(input);
                }
            }
        } }
        return list;
   }
   void initGameKey(Canvas canvas, GameKey gameKey)
   {
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      CommonSeps jtemp17;
        int key;
        key = canvas.getKeyCode_1_int(gameKey.getId());
        if (key < 0 && -key < JR_len(this.negativePlatformToGameKeyMapping)) {
            this.negativePlatformToGameKeyMapping[JR_index((void *)(this.negativePlatformToGameKeyMapping), -key)] = gameKey;
        } else if (key > 0) {
            if (this.platformToGameKeyMapping[JR_index((void *)(this.platformToGameKeyMapping), key)] == this.gameKeyFactory.NONE) {
                this.platformToGameKeyMapping[JR_index((void *)(this.platformToGameKeyMapping), key)] = gameKey;
            }
        } else {
            jtemp17 = CommonSeps_getInstance();
            jtemp16 = (StringMaker { }).jinit_StringMaker_0();
            jtemp15 = jtemp16.append(gameKey.toString());
            jtemp14 = jtemp15.append(jtemp17.COLON_SEP);
            jtemp13 = jtemp14.appendint(key);
            PreLogUtil_putOE(jtemp13.toString(), this, this.commonStrings.INIT, (Exception { }).jinit_Exception_0());
        }
   }
   int getSmallestCanvasGameKeyCode(Canvas canvas)
   {
      GameKey jtemp18;
        int nextKey;
        int smallestKey;
        nextKey = 0;
        smallestKey = 0;
        
        { int index; for (index = JR_len(this.mappedGameKeys); --index >= 0; ) {
            jtemp18 = this.mappedGameKeys[JR_index((void *)(this.mappedGameKeys), index)];
            nextKey = canvas.getKeyCode_1_int(jtemp18.getId());
            if (nextKey < smallestKey) {
                smallestKey = nextKey;
            }
        } }
        return smallestKey;
   }
   virtual void init(Canvas canvas)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GameKey * negativePlatformToGameKeyMapping;
            int smallestKey;
            negativePlatformToGameKeyMapping = ((GameKey *) JR_newArray(sizeof(GameKey), 0));
            smallestKey = this.getSmallestCanvasGameKeyCode(canvas);
            if (smallestKey < 0) {
                smallestKey--;
                if (smallestKey < -256) {
                    smallestKey = -256;
                }
                negativePlatformToGameKeyMapping = ((GameKey *) JR_newArray(sizeof(GameKey), -smallestKey));
                
                { int index; for (index = JR_len(negativePlatformToGameKeyMapping); --index >= 0; ) {
                    negativePlatformToGameKeyMapping[JR_index((void *)(negativePlatformToGameKeyMapping), index)] = this.gameKeyFactory.NONE;
                } }
                this.negativePlatformToGameKeyMapping = negativePlatformToGameKeyMapping;
            }
            
            { int index; for (index = JR_len(this.mappedGameKeys); --index >= 0; ) {
                this.initGameKey(canvas, this.mappedGameKeys[JR_index((void *)(this.mappedGameKeys), index)]);
            } }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (true) {
            Throwable t = (Throwable)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, t);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual GameKey getInstanceForCanvas(Canvas canvas, int id)
   {
        if (id >= 0 && id < JR_len(this.platformToGameKeyMapping)) {
            return this.platformToGameKeyMapping[JR_index((void *)(this.platformToGameKeyMapping), id)];
        } else if (id < 0 && -id < JR_len(this.negativePlatformToGameKeyMapping)) {
            return this.negativePlatformToGameKeyMapping[JR_index((void *)(this.negativePlatformToGameKeyMapping), -id)];
        } else {
            return this.gameKeyFactory.NONE;
        }
   }
   virtual GameKey getInstance1(int id)
   {
        if (id >= 0 && id < JR_len(this.platformToGameKeyMapping)) {
            return this.platformToGameKeyMapping[JR_index((void *)(this.platformToGameKeyMapping), id)];
        } else if (id < 0 && -id < JR_len(this.negativePlatformToGameKeyMapping)) {
            return this.negativePlatformToGameKeyMapping[JR_index((void *)(this.negativePlatformToGameKeyMapping), -id)];
        } else {
            return this.gameKeyFactory.NONE;
        }
   }
};

JObject InputToGameKeyMapping_instance;

void InputToGameKeyMapping_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   InputToGameKeyMapping_instance = jtemp1.NULL_OBJECT;
}

InputToGameKeyMapping InputToGameKeyMapping_getNullInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((InputToGameKeyMapping_jclinit(), InputToGameKeyMapping_instance) == jtemp2.NULL_OBJECT) {
            InputToGameKeyMapping_instance = (InputToGameKeyMapping { }).jinit_InputToGameKeyMapping_0();
        }
        return ((InputToGameKeyMapping)((InputToGameKeyMapping_jclinit(), InputToGameKeyMapping_instance)));
}


