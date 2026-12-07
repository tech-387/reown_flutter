import 'dart:convert';

import 'package:reown_core/utils/constants.dart';
import 'package:reown_core/utils/protocol_texts.dart';

class TVFData {
  final List<String>? rpcMethods;
  final String? chainId;
  final List<String>? contractAddresses;
  final List<String>? txHashes;
  final dynamic requestParams;

  const TVFData({
    this.rpcMethods,
    this.chainId,
    this.contractAddresses,
    this.txHashes,
    this.requestParams,
  });

  Map<String, dynamic> toJson({bool includeAll = false}) => {
    'rpcMethods': rpcMethods,
    'chainId': chainId,
    'contractAddresses': contractAddresses,
    // requestParams is not included in this method because this is used to add tvf data to the publish method
    if (includeAll) 'txHashes': txHashes,
  };

  TVFData copyWith({
    List<String>? rpcMethods,
    String? chainId,
    List<String>? contractAddresses,
    List<String>? txHashes,
    dynamic requestParams,
  }) {
    return TVFData(
      rpcMethods: rpcMethods ?? this.rpcMethods,
      chainId: chainId ?? this.chainId,
      contractAddresses: contractAddresses ?? this.contractAddresses,
      txHashes: txHashes ?? this.txHashes,
      requestParams: requestParams ?? this.requestParams,
    );
  }

  @override
  String toString() => jsonEncode(toJson());

  static final tvfRequestMethods = [
    MethodsConstants.ethSendTransaction,
    ProtocolTexts.text('c34'),
    'solana_signAndSendTransaction',
    'solana_signTransaction',
    'solana_signAllTransactions',
    ProtocolTexts.text('c36'),
    // Cosmos
    'cosmos_signDirect',
    // 'cosmos_signAmino',
    // Polkadot
    'polkadot_signTransaction',
    // Near
    'near_signTransaction',
    'near_signTransactions',
    // Stacks
    'stx_transferStx',
    // Bitcoin
    'sendTransfer',
    // Hedera
    'hedera_signAndExecuteTransaction',
    'hedera_executeTransaction',
    // TRON
    ProtocolTexts.text('c35'),
    // XRPL
    'xrpl_signTransaction',
    'xrpl_signTransactionFor',
    // Algorand
    'algo_signTxn',
    // SUI
    'sui_signTransaction',
    'sui_signAndExecuteTransaction',
    // Stellar
    'stellar_signXDR',
    'stellar_signAndSubmitXDR',
  ];
}
