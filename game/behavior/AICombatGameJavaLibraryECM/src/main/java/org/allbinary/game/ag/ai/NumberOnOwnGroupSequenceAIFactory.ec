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
// package org.allbinary.game.ag.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "NumberInSameGroupSequence"
import "BasicArrayListD"
import "BasicArrayList"
import "StringMaker"
import "CommonStrings"
import "NumberOnOwnGroupSequenceAI"
import "ArtificialIntelligenceInterface"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"

public class NumberOnOwnGroupSequenceAIFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_NumberOnOwnGroupSequenceAIFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }

   NumberOnOwnGroupSequenceAIFactory jinit_NumberOnOwnGroupSequenceAIFactory_0()
   {
      jinit_JObject_0();
      jfields_NumberOnOwnGroupSequenceAIFactory();
      return this;
   }
   virtual JObject getInstance4(ABHashtable hashtable, JObject * artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      NumberInSameGroupSequence jtemp1;
        Integer * integerArray;
        BasicArrayList list;
        StringMaker stringBuffer;
        CommonStrings commonStrings;
        Integer * numberOnSameTeam;
        jtemp1 = NumberInSameGroupSequence_getInstance();
        integerArray = jtemp1.NUMBER_ON_SAME_TEAM_SEQUENCE;
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        { int index; for (index = 0; index < JR_len(integerArray); index++) {
            JObject integerCanBeNull;
            integerCanBeNull = hashtable.get_(((JObject)(integerArray[JR_index((void *)(integerArray), index)])));
            if (integerCanBeNull == null) {
                break;
            }
            list.add(integerCanBeNull);
        } }
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Total AI Properties: "));
        stringBuffer.appendint(list.size());
        stringBuffer.append(JR_lit(" == Total AI: "));
        stringBuffer.appendint(JR_len(artificialIntelligenceInterface));
        stringBuffer.append(JR_lit(" + 1"));
        commonStrings = CommonStrings_getInstance();
        this.logUtil.putF(stringBuffer.toString(), this, commonStrings.GET_INSTANCE);
        if (JR_len(artificialIntelligenceInterface) - 1 > list.size()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not enough AI properties.")));
        }
        if (JR_len(artificialIntelligenceInterface) - 1 < list.size()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Too Many AI properties.")));
        }
        numberOnSameTeam = ((Integer *) JR_newArray(sizeof(Integer), list.size()));
        { int index; for (index = 0; index < JR_len(numberOnSameTeam); index++) {
            numberOnSameTeam[JR_index((void *)(numberOnSameTeam), index)] = ((Integer)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
        } }
        return (NumberOnOwnGroupSequenceAI { }).jinit_NumberOnOwnGroupSequenceAI_4((void *)(numberOnSameTeam), (void *)(artificialIntelligenceInterface), ownerLayerInterface, gameInput);
   }
};


void NumberOnOwnGroupSequenceAIFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


