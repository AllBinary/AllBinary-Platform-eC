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
// package org.allbinary.logic.math.permutations
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TsUtil"
import "Visitor"
import "ComparableObject"
import "Arrays"
import "ObjectPermutationVisitor"

public class OrderedObjectArrayPermutationUtil : JObject
{
public:
   JString TOTAL_ITERATIONS_TABLE;
   JString FINISHED;

   void jfields_OrderedObjectArrayPermutationUtil()
   {
    this.TOTAL_ITERATIONS_TABLE = JR_lit("Total Iterations: ");
    this.FINISHED = JR_lit("\nFINISHED");
   }
   OrderedObjectArrayPermutationUtil jinit_OrderedObjectArrayPermutationUtil_0()
   {
      jinit_JObject_0();
      jfields_OrderedObjectArrayPermutationUtil();
      {
      }
      return this;
   }
   virtual void getNext(JObject * data)
   {
        int length;
        int i;
        TsUtil tsUtil;
        int j;
        length = JR_len(data);
        i = length - 1;
        tsUtil = TsUtil_getInstance();
        while (tsUtil.hashCode1(data[JR_index((void *)(data), i - 1)]) >= tsUtil.hashCode1(data[JR_index((void *)(data), i)])) {
            i = i - 1;
        }
        j = length;
        while (tsUtil.hashCode1(data[JR_index((void *)(data), j - 1)]) <= tsUtil.hashCode1(data[JR_index((void *)(data), i - 1)])) {
            j = j - 1;
        }
        this.swap((void *)(data), i - 1, j - 1);
        i++;
        j = length;
        while (i < j) {
            this.swap((void *)(data), i - 1, j - 1);
            i++;
            j--;
        }
   }
   virtual void swap(JObject * data, int a, int b)
   {
        JObject temp;
        temp = data[JR_index((void *)(data), a)];
        data[JR_index((void *)(data), a)] = data[JR_index((void *)(data), b)];
        data[JR_index((void *)(data), b)] = temp;
   }
   virtual int64 factorial(int dataLength)
   {
        int64 temp;
        temp = 1LL;
        if (dataLength > 1) {
            { int i; for (i = 1; i <= dataLength; i++) {
                temp *= ((int64) i);
            } }
        }
        return temp;
   }
   virtual void generate(JObject * data, Visitor visitor)
   {
        int64 iterations;
        iterations = this.factorial(JR_len(data));
        JR_print(JR_ofString(this.TOTAL_ITERATIONS_TABLE));
        JR_println(JR_ofLong(iterations));
        { int64 count; for (count = 0LL; count < iterations - 1LL; count++) {
            this.getNext((void *)(data));
            visitor.visit(this);
        } }
        JR_println(JR_ofString(this.FINISHED));
   }
};

OrderedObjectArrayPermutationUtil OrderedObjectArrayPermutationUtil_instance;

void OrderedObjectArrayPermutationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OrderedObjectArrayPermutationUtil_instance = (OrderedObjectArrayPermutationUtil { }).jinit_OrderedObjectArrayPermutationUtil_0();
}

OrderedObjectArrayPermutationUtil OrderedObjectArrayPermutationUtil_getInstance()
{
        return (OrderedObjectArrayPermutationUtil_jclinit(), OrderedObjectArrayPermutationUtil_instance);
}

void OrderedObjectArrayPermutationUtil_main_(JString * args)
{
      OrderedObjectArrayPermutationUtil jtemp1;
        int TOTAL;
        JObject * data;
        ObjectPermutationVisitor permutationVisitor;
        JString ORIGINAL_DATA_LABEL;
        TOTAL = 7;
        data = ((JObject *) JR_newArray(sizeof(JObject), TOTAL));
        { int i; for (i = 0; i < TOTAL; i++) {
            data[JR_index((void *)(data), i)] = (ComparableObject { }).jinit_ComparableObject_0();
        } }
        Arrays_sort((void *)(data));
        permutationVisitor = (ObjectPermutationVisitor { }).jinit_ObjectPermutationVisitor_1((void *)(data));
        ORIGINAL_DATA_LABEL = JR_lit("Original Data: ");
        JR_print(JR_ofString(ORIGINAL_DATA_LABEL));
        permutationVisitor.visit((void *)(data));
        jtemp1 = OrderedObjectArrayPermutationUtil_getInstance();
        jtemp1.generate((void *)(data), permutationVisitor);
}


