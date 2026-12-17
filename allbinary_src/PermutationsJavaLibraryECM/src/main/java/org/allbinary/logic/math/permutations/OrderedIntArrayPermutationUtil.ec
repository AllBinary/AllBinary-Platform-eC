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
import "Visitor"
import "IntPermutationVisitor"
import "StringMaker"

public class OrderedIntArrayPermutationUtil : JObject
{
public:
   JString TOTAL_ITERATIONS_TABLE;
   JString FINISHED;

   void jfields_OrderedIntArrayPermutationUtil()
   {
    this.TOTAL_ITERATIONS_TABLE = JR_lit("Total Iterations: ");
    this.FINISHED = JR_lit("\nFINISHED");
   }
   OrderedIntArrayPermutationUtil jinit_OrderedIntArrayPermutationUtil_0()
   {
      jinit_JObject_0();
      jfields_OrderedIntArrayPermutationUtil();
      {
      }
      return this;
   }
   virtual void getNext(int * data)
   {
        int length;
        int i;
        int j;
        length = JR_len(data);
        i = length - 1;
        while (data[JR_index((void *)(data), i - 1)] >= data[JR_index((void *)(data), i)]) {
            i = i - 1;
        }
        j = length;
        while (data[JR_index((void *)(data), j - 1)] <= data[JR_index((void *)(data), i - 1)]) {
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
   virtual void swap(int * data, int a, int b)
   {
        int temp;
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
   virtual void generate(int * data, Visitor visitor)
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

OrderedIntArrayPermutationUtil OrderedIntArrayPermutationUtil_instance;

void OrderedIntArrayPermutationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OrderedIntArrayPermutationUtil_instance = (OrderedIntArrayPermutationUtil { }).jinit_OrderedIntArrayPermutationUtil_0();
}

OrderedIntArrayPermutationUtil OrderedIntArrayPermutationUtil_getInstance()
{
        return (OrderedIntArrayPermutationUtil_jclinit(), OrderedIntArrayPermutationUtil_instance);
}

void OrderedIntArrayPermutationUtil_main_(JString * args)
{
      OrderedIntArrayPermutationUtil jtemp1;
        int TOTAL;
        int * data;
        IntPermutationVisitor permutationVisitor;
        JString ORIGINAL_DATA_LABEL;
        TOTAL = 3;
        data = ((int *) JR_newArray(sizeof(int), TOTAL));
        { int i; for (i = 0; i < TOTAL; i++) {
            data[JR_index((void *)(data), i)] = i;
        } }
        permutationVisitor = (IntPermutationVisitor { }).jinit_IntPermutationVisitor_1((void *)(data));
        ORIGINAL_DATA_LABEL = JR_lit("Original Data: ");
        JR_print(JR_ofString(ORIGINAL_DATA_LABEL));
        permutationVisitor.print_2((void *)(data), (StringMaker { }).jinit_StringMaker_0());
        jtemp1 = OrderedIntArrayPermutationUtil_getInstance();
        jtemp1.generate((void *)(data), permutationVisitor);
}


