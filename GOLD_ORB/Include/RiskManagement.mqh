//+------------------------------------------------------------------+
//|                                                 TradeVirtual.mqh |
//|                                              Playground Inc 2021 |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Playground Inc 2021"
#property link      "https://www.mql5.com"
#property version   "1.00"






void MonitorVirtualPostion(VirtualTradeInfo &trade_info)

  {

   int i = 0;
   int total_positions = ArraySize(trade_info.position);
//printf(ArraySize(VTrade.position));


   if(total_positions!=0)
     {

      for(i=0 ; i <= total_positions -1; i++)

        {


         if(trade_info.position[i].type == "long" && SymbolInfoDouble(_Symbol,SYMBOL_BID) >= trade_info.position[i].tp && trade_info.position[i].tp > 0)

           {

            //update deals
            tradevirtual.TakeProfit(trade_info,i);

            //update close trade
            //Update position
            trade_info.position[i].comment = "closed";
           }

         //Print("Stoploss = ",  VTrade.position[i].sl);
         //Print("Current_Price = ", SymbolInfoDouble(_Symbol,SYMBOL_BID));
         if(trade_info.position[i].type == "long" && SymbolInfoDouble(_Symbol,SYMBOL_BID) <= trade_info.position[i].sl)

           {

            //update deals
            tradevirtual.StopLoss(trade_info,i);

            //update close trade
            //Update position
            trade_info.position[i].comment = "closed";

           }


         if(trade_info.position[i].type == "short" && SymbolInfoDouble(_Symbol,SYMBOL_ASK) <= trade_info.position[i].tp && trade_info.position[i].tp > 0)

           {
            //update deals
            tradevirtual.TakeProfit(trade_info,i);

            //update close trade
            //Update position
            trade_info.position[i].comment = "closed";

           }


         if(trade_info.position[i].type == "short" && SymbolInfoDouble(_Symbol,SYMBOL_ASK) >= trade_info.position[i].sl)

           {

            //update deals
            tradevirtual.StopLoss(trade_info,i);


            //update close trade
            //Update position
            trade_info.position[i].comment = "closed";

           }

        }


      //Update Position container - resizing
      bool position_update = false;
      i=0;
      do

        {
         total_positions = ArraySize(trade_info.position);
         for(i=0 ; i <= total_positions -1; i++)

           {

            if(total_positions ==0)
               position_update = true;

            if(trade_info.position[i].comment == "closed")
              {
               //remove this element on the array
               ArrayRemove(trade_info.position,i,1);


               if(i== total_positions-1)

                 {
                  position_update = true;
                 }

               break;

              }

            if(i== total_positions-1)

              {
               position_update = true;
              }

           }
        }
      while(position_update == false);

     }

  }
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CheckSlope(VirtualTradeInfo &trade_info, int offset_length)
//+------------------------------------------------------------------+
  {


   int deal_size = ArraySize(trade_info.deals);
   int index = deal_size -1;
//int offset_length = 5;

   if(deal_size > offset_length)
     {

      if((trade_info.deals[index].balance - trade_info.deals[index-(offset_length)].balance)>0)

        {


         return(true);
        }
      else
         return(false);
     }

   else
      return(false);

  }
//+------------------------------------------------------------------+
bool LossStreakCounter(VirtualTradeInfo &trade_info, double streak)
  {
   int streak_count = (int)MathRound(streak);
   if(streak_count <= 0)
      return(false);

   int index = ArraySize(trade_info.closetrades)-1;
   double container[];
   ArrayResize(container,streak_count);
   int i =0;

   if(ArraySize(trade_info.closetrades) >= streak_count)
     {

      for(i = index ; i> index - streak_count; i--)

        {

         if(trade_info.closetrades[i].result == "WIN")
            container[index - i] = 0;

         if(trade_info.closetrades[i].result == "LOSS")
            container[index - i] = 1;

        }

      if(MathSum(container) == streak_count)
        {
         return(true);
        }
      else
         return(false);
     }

   else
      return (false);
      
     

  }
//+------------------------------------------------------------------+

