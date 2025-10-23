//
//  Keccak.swift
//  SwiftKeccak
//
//  Created by Pelle Steffen Braendgaard on 7/22/17.
//  Copyright © 2017 Consensys AG. All rights reserved.
//

import Foundation
import KeccakTiny
import Sha3Tiny

public func keccak256(_ data: Data) -> Data {
    return data.withUnsafeBytes { (inputBytes: UnsafeRawBufferPointer) -> Data in
        var output = Data(count: 32)
        _ = output.withUnsafeMutableBytes { (outputBytes: UnsafeMutableRawBufferPointer) in
            keccak_256(
                outputBytes.baseAddress!.assumingMemoryBound(to: UInt8.self),
                32,
                inputBytes.baseAddress!.assumingMemoryBound(to: UInt8.self),
                data.count
            )
        }
        return output
    }
}

public func keccak256(_ string: String) -> Data {
    return keccak256(string.data(using: String.Encoding.utf8)!)
}

public func sha3Final256(_ data: Data) -> Data {
    let nsData = data as NSData
    let input = nsData.bytes.bindMemory(to: UInt8.self, capacity: data.count)
    let result = UnsafeMutablePointer<UInt8>.allocate(capacity: 32)
    sha3_256(result, 32, input, data.count)
    return Data(bytes: result, count: 32)
}

public func sha3Final256(_ string: String) -> Data {
    return sha3Final256(string.data(using: String.Encoding.utf8)!)
}

extension Data {
    public func keccak() -> Data {
        return keccak256(self)
    }

    public func sha3Final() -> Data {
        return sha3Final256(self)
    }

}

extension String {
    public func keccak() -> Data {
        return keccak256(self)
    }
    public func sha3Final() -> Data {
        return sha3Final256(self)
    }
}
